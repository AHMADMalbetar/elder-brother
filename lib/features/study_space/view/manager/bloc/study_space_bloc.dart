import 'dart:async';

import 'package:common_package/common_package.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/models/study_category_record.dart';
import '../../../data/models/study_file_record.dart';
import '../../../data/study_space_exceptions.dart';
import '../../../data/study_space_repository.dart';
import '../../../domain/picked_study_file.dart';
import '../../../domain/study_space_models.dart';

part 'study_space_event.dart';
part 'study_space_state.dart';

@injectable
class StudySpaceBloc extends Bloc<StudySpaceEvent, StudySpaceState> {
  StudySpaceBloc(this.repository) : super(const StudySpaceState()) {
    on<StudySpaceStarted>(_started);
    on<StudyCategorySelected>(_categorySelected);
    on<StudySearchChanged>(_searchChanged);
    on<CreateStudyCategoryRequested>(_createCategoryRequested);
    on<RenameStudyCategoryRequested>(_renameCategoryRequested);
    on<DeleteStudyCategoryRequested>(_deleteCategoryRequested);
    on<ImportStudyFilesRequested>(_importFilesRequested);
    on<MoveStudyFileRequested>(_moveFileRequested);
    on<DeleteStudyFileRequested>(_deleteFileRequested);
    on<OpenStudyFileRequested>(_openFileRequested);
    on<_StudyCategoriesChanged>(_categoriesChanged);
    on<_StudyCategoriesWatchFailed>(_categoriesWatchFailed);
  }

  final StudySpaceRepository repository;
  StreamSubscription<List<StudyCategorySummary>>? _categoriesSubscription;

  Future<void> _started(
    StudySpaceStarted event,
    Emitter<StudySpaceState> emit,
  ) async {
    await _categoriesSubscription?.cancel();
    final ownerAvailable = repository.activeOwnerHash != null;
    emit(
      state.copyWith(
        status: BlocStatus.loading,
        ownerAvailable: ownerAvailable,
        clearError: true,
        categories: const [],
        files: const [],
        clearSelectedCategory: true,
      ),
    );
    if (!ownerAvailable) {
      emit(state.copyWith(status: BlocStatus.success));
      return;
    }
    _categoriesSubscription = repository.watchCategories().listen(
      (categories) => add(_StudyCategoriesChanged(categories)),
      onError: (Object error, StackTrace _) =>
          add(_StudyCategoriesWatchFailed(_errorKey(error))),
    );
  }

  Future<void> _categoriesChanged(
    _StudyCategoriesChanged event,
    Emitter<StudySpaceState> emit,
  ) async {
    var selectedCategoryId = state.selectedCategoryId;
    if (selectedCategoryId != null &&
        !event.categories.any(
          (category) => category.id == selectedCategoryId,
        )) {
      selectedCategoryId = null;
    }
    emit(
      state.copyWith(
        status: BlocStatus.success,
        categories: event.categories,
        selectedCategoryId: selectedCategoryId,
        clearError: true,
      ),
    );
    if (selectedCategoryId != null) {
      await _loadFiles(emit, selectedCategoryId);
    }
  }

  void _categoriesWatchFailed(
    _StudyCategoriesWatchFailed event,
    Emitter<StudySpaceState> emit,
  ) {
    emit(
      state.copyWith(status: BlocStatus.failed, errorMessage: event.message),
    );
  }

  Future<void> _categorySelected(
    StudyCategorySelected event,
    Emitter<StudySpaceState> emit,
  ) async {
    emit(state.copyWith(selectedCategoryId: event.categoryId));
    await _loadFiles(emit, event.categoryId);
  }

  Future<void> _searchChanged(
    StudySearchChanged event,
    Emitter<StudySpaceState> emit,
  ) async {
    emit(state.copyWith(query: event.query));
    final categoryId = state.selectedCategoryId;
    if (categoryId != null) await _loadFiles(emit, categoryId);
  }

  Future<void> _createCategoryRequested(
    CreateStudyCategoryRequested event,
    Emitter<StudySpaceState> emit,
  ) async {
    await _perform(emit, () => repository.createCategory(event.name));
  }

  Future<void> _renameCategoryRequested(
    RenameStudyCategoryRequested event,
    Emitter<StudySpaceState> emit,
  ) async {
    await _perform(
      emit,
      () => repository.renameCategory(event.categoryId, event.name),
    );
  }

  Future<void> _deleteCategoryRequested(
    DeleteStudyCategoryRequested event,
    Emitter<StudySpaceState> emit,
  ) async {
    await _perform(emit, () => repository.deleteCategory(event.categoryId));
    if (state.selectedCategoryId == event.categoryId) {
      emit(state.copyWith(clearSelectedCategory: true, files: const []));
    }
  }

  Future<void> _importFilesRequested(
    ImportStudyFilesRequested event,
    Emitter<StudySpaceState> emit,
  ) async {
    await _perform(
      emit,
      () => repository.importFiles(event.files, event.categoryId),
    );
    if (state.selectedCategoryId == event.categoryId) {
      await _loadFiles(emit, event.categoryId);
    }
  }

  Future<void> _moveFileRequested(
    MoveStudyFileRequested event,
    Emitter<StudySpaceState> emit,
  ) async {
    await _perform(
      emit,
      () => repository.moveFile(event.fileId, event.categoryId),
    );
    if (state.selectedCategoryId != null) {
      await _loadFiles(emit, state.selectedCategoryId!);
    }
  }

  Future<void> _deleteFileRequested(
    DeleteStudyFileRequested event,
    Emitter<StudySpaceState> emit,
  ) async {
    await _perform(emit, () => repository.deleteFile(event.fileId));
    if (state.selectedCategoryId != null) {
      await _loadFiles(emit, state.selectedCategoryId!);
    }
  }

  Future<void> _openFileRequested(
    OpenStudyFileRequested event,
    Emitter<StudySpaceState> emit,
  ) async {
    await _perform(emit, () => repository.openFile(event.file));
  }

  Future<void> _loadFiles(Emitter<StudySpaceState> emit, int categoryId) async {
    try {
      final files = await repository.getFiles(categoryId, query: state.query);
      emit(state.copyWith(files: files, status: BlocStatus.success));
    } catch (error) {
      emit(
        state.copyWith(
          status: BlocStatus.failed,
          errorMessage: _errorKey(error),
        ),
      );
    }
  }

  Future<void> _perform<T>(
    Emitter<StudySpaceState> emit,
    Future<T> Function() operation,
  ) async {
    emit(state.copyWith(status: BlocStatus.loading, clearError: true));
    try {
      await operation();
      emit(state.copyWith(status: BlocStatus.success, clearError: true));
    } catch (error) {
      emit(
        state.copyWith(
          status: BlocStatus.failed,
          errorMessage: _errorKey(error),
        ),
      );
    }
  }

  static String _errorKey(Object error) {
    if (error is StudySpaceException) return error.messageKey;
    return 'study_space.generic_error';
  }

  Future<StudyCategoryRecord> createCategory(String name) {
    return repository.createCategory(name);
  }

  @override
  Future<void> close() async {
    await _categoriesSubscription?.cancel();
    return super.close();
  }
}
