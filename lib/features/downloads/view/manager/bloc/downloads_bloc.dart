import 'dart:async';

import 'package:common_package/common_package.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/models/downloaded_media_record.dart';
import '../../../data/services/download_queue_service.dart';
import '../../../data/source/downloads_local_data_source.dart';

part 'downloads_event.dart';
part 'downloads_state.dart';

@injectable
class DownloadsBloc extends Bloc<DownloadsEvent, DownloadsState> {
  DownloadsBloc(this._localDataSource, this._downloadQueueService)
    : super(const DownloadsState()) {
    on<WatchDownloadsStarted>(_watchDownloadsStarted);
    on<_DownloadsRecordsChanged>(_downloadsRecordsChanged);
    on<_DownloadsWatchFailed>(_downloadsWatchFailed);
    on<PauseDownloadRequested>(_pauseDownloadRequested);
    on<ResumeDownloadRequested>(_resumeDownloadRequested);
    on<CancelDownloadRequested>(_cancelDownloadRequested);
    on<RetryDownloadRequested>(_retryDownloadRequested);
    on<DeleteDownloadRequested>(_deleteDownloadRequested);
  }

  final DownloadsLocalDataSource _localDataSource;
  final DownloadQueueService _downloadQueueService;
  StreamSubscription<List<DownloadedMediaRecord>>? _recordsSubscription;

  Future<void> _watchDownloadsStarted(
    WatchDownloadsStarted event,
    Emitter<DownloadsState> emit,
  ) async {
    emit(state.copyWith(status: BlocStatus.loading, clearError: true));
    await _recordsSubscription?.cancel();
    _recordsSubscription = _localDataSource.watchAll().listen(
      (records) => add(_DownloadsRecordsChanged(records)),
      onError: (Object error) => add(_DownloadsWatchFailed(error.toString())),
    );
  }

  void _downloadsRecordsChanged(
    _DownloadsRecordsChanged event,
    Emitter<DownloadsState> emit,
  ) {
    emit(
      state.copyWith(
        status: BlocStatus.success,
        records: event.records,
        clearError: true,
      ),
    );
  }

  void _downloadsWatchFailed(
    _DownloadsWatchFailed event,
    Emitter<DownloadsState> emit,
  ) {
    emit(
      state.copyWith(status: BlocStatus.failed, errorMessage: event.message),
    );
  }

  Future<void> _pauseDownloadRequested(
    PauseDownloadRequested event,
    Emitter<DownloadsState> emit,
  ) async {
    await _downloadQueueService.pause(event.record);
  }

  Future<void> _resumeDownloadRequested(
    ResumeDownloadRequested event,
    Emitter<DownloadsState> emit,
  ) async {
    await _downloadQueueService.resume(event.record);
  }

  Future<void> _cancelDownloadRequested(
    CancelDownloadRequested event,
    Emitter<DownloadsState> emit,
  ) async {
    await _downloadQueueService.cancel(event.record);
  }

  Future<void> _retryDownloadRequested(
    RetryDownloadRequested event,
    Emitter<DownloadsState> emit,
  ) async {
    await _downloadQueueService.retry(event.record);
  }

  Future<void> _deleteDownloadRequested(
    DeleteDownloadRequested event,
    Emitter<DownloadsState> emit,
  ) async {
    await _downloadQueueService.delete(event.record);
  }

  @override
  Future<void> close() async {
    await _recordsSubscription?.cancel();
    return super.close();
  }
}
