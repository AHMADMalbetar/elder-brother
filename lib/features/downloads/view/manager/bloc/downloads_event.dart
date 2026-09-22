part of 'downloads_bloc.dart';

abstract class DownloadsEvent {}

class WatchDownloadsStarted extends DownloadsEvent {}

class PauseDownloadRequested extends DownloadsEvent {
  PauseDownloadRequested(this.record);

  final DownloadedMediaRecord record;
}

class ResumeDownloadRequested extends DownloadsEvent {
  ResumeDownloadRequested(this.record);

  final DownloadedMediaRecord record;
}

class CancelDownloadRequested extends DownloadsEvent {
  CancelDownloadRequested(this.record);

  final DownloadedMediaRecord record;
}

class RetryDownloadRequested extends DownloadsEvent {
  RetryDownloadRequested(this.record);

  final DownloadedMediaRecord record;
}

class DeleteDownloadRequested extends DownloadsEvent {
  DeleteDownloadRequested(this.record);

  final DownloadedMediaRecord record;
}

class _DownloadsRecordsChanged extends DownloadsEvent {
  _DownloadsRecordsChanged(this.records);

  final List<DownloadedMediaRecord> records;
}

class _DownloadsWatchFailed extends DownloadsEvent {
  _DownloadsWatchFailed(this.message);

  final String message;
}
