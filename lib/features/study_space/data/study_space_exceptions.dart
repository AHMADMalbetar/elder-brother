class StudySpaceException implements Exception {
  const StudySpaceException(this.messageKey, [this.cause]);

  final String messageKey;
  final Object? cause;

  @override
  String toString() => messageKey;
}

class StudySpaceUnauthenticatedException extends StudySpaceException {
  const StudySpaceUnauthenticatedException()
    : super('study_space.owner_unavailable');
}

class DuplicateStudyCategoryException extends StudySpaceException {
  const DuplicateStudyCategoryException()
    : super('study_space.duplicate_category');
}

class StudySpaceImportException extends StudySpaceException {
  const StudySpaceImportException([Object? cause])
    : super('study_space.import_failed', cause);
}
