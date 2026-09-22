part of 'study_space_bloc.dart';

abstract class StudySpaceEvent {}

class StudySpaceStarted extends StudySpaceEvent {}

class StudyCategorySelected extends StudySpaceEvent {
  StudyCategorySelected(this.categoryId);

  final int categoryId;
}

class StudySearchChanged extends StudySpaceEvent {
  StudySearchChanged(this.query);

  final String query;
}

class CreateStudyCategoryRequested extends StudySpaceEvent {
  CreateStudyCategoryRequested(this.name);

  final String name;
}

class RenameStudyCategoryRequested extends StudySpaceEvent {
  RenameStudyCategoryRequested(this.categoryId, this.name);

  final int categoryId;
  final String name;
}

class DeleteStudyCategoryRequested extends StudySpaceEvent {
  DeleteStudyCategoryRequested(this.categoryId);

  final int categoryId;
}

class ImportStudyFilesRequested extends StudySpaceEvent {
  ImportStudyFilesRequested(this.files, this.categoryId);

  final List<PickedStudyFile> files;
  final int categoryId;
}

class MoveStudyFileRequested extends StudySpaceEvent {
  MoveStudyFileRequested(this.fileId, this.categoryId);

  final int fileId;
  final int categoryId;
}

class DeleteStudyFileRequested extends StudySpaceEvent {
  DeleteStudyFileRequested(this.fileId);

  final int fileId;
}

class OpenStudyFileRequested extends StudySpaceEvent {
  OpenStudyFileRequested(this.file);

  final StudyFileRecord file;
}

class _StudyCategoriesChanged extends StudySpaceEvent {
  _StudyCategoriesChanged(this.categories);

  final List<StudyCategorySummary> categories;
}

class _StudyCategoriesWatchFailed extends StudySpaceEvent {
  _StudyCategoriesWatchFailed(this.message);

  final String message;
}
