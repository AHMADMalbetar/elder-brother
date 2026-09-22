part of 'study_space_bloc.dart';

class StudySpaceState {
  const StudySpaceState({
    this.status,
    this.categories = const [],
    this.files = const [],
    this.selectedCategoryId,
    this.query = '',
    this.ownerAvailable = false,
    this.errorMessage,
  });

  final BlocStatus? status;
  final List<StudyCategorySummary> categories;
  final List<StudyFileRecord> files;
  final int? selectedCategoryId;
  final String query;
  final bool ownerAvailable;
  final String? errorMessage;

  StudyCategorySummary? get selectedCategory {
    final id = selectedCategoryId;
    if (id == null) return null;
    for (final category in categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  StudySpaceState copyWith({
    BlocStatus? status,
    List<StudyCategorySummary>? categories,
    List<StudyFileRecord>? files,
    int? selectedCategoryId,
    String? query,
    bool? ownerAvailable,
    String? errorMessage,
    bool clearSelectedCategory = false,
    bool clearError = false,
  }) {
    return StudySpaceState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      files: files ?? this.files,
      selectedCategoryId: clearSelectedCategory
          ? null
          : (selectedCategoryId ?? this.selectedCategoryId),
      query: query ?? this.query,
      ownerAvailable: ownerAvailable ?? this.ownerAvailable,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
