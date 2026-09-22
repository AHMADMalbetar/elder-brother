part of 'downloads_bloc.dart';

class DownloadsState {
  const DownloadsState({
    this.status,
    this.records = const [],
    this.errorMessage,
  });

  final BlocStatus? status;
  final List<DownloadedMediaRecord> records;
  final String? errorMessage;

  List<DownloadedMediaRecord> get activeRecords => records
      .where(
        (record) =>
            record.status == DownloadStatus.queued ||
            record.status == DownloadStatus.running ||
            record.status == DownloadStatus.paused ||
            record.status == DownloadStatus.encrypting ||
            record.status == DownloadStatus.expired ||
            record.status == DownloadStatus.failed,
      )
      .toList();

  List<DownloadedMediaRecord> get completedRecords => records
      .where((record) => record.status == DownloadStatus.completed)
      .toList();

  List<DownloadedMediaRecord> get videoRecords => records
      .where((record) => record.type == DownloadedMediaType.video)
      .toList();

  List<DownloadedMediaRecord> get fileRecords => records
      .where((record) => record.type == DownloadedMediaType.file)
      .toList();

  DownloadsState copyWith({
    BlocStatus? status,
    List<DownloadedMediaRecord>? records,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DownloadsState(
      status: status ?? this.status,
      records: records ?? this.records,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
