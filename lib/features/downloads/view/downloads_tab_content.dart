import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:open_filex/open_filex.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/motion/app_motion.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../courses/view/course_pdf_viewer_screen.dart';
import '../../courses/view/course_video_player_screen.dart';
import '../data/download_error_sanitizer.dart';
import '../data/models/downloaded_media_record.dart';
import '../data/services/offline_video_playback_service.dart';
import '../data/source/downloads_local_data_source.dart';
import 'download_formatters.dart';
import 'manager/bloc/downloads_bloc.dart';
import 'widgets/download_progress_bar.dart';
import 'widgets/download_section_header.dart';
import 'widgets/downloads_segment_tabs.dart';

class DownloadsTabContent extends StatefulWidget {
  const DownloadsTabContent({super.key, this.bloc});

  final DownloadsBloc? bloc;

  @override
  State<DownloadsTabContent> createState() => _DownloadsTabContentState();
}

class _DownloadsTabContentState extends State<DownloadsTabContent>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  DownloadsBloc? _bloc;
  bool _ownsBloc = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _bloc = widget.bloc;
    if (_bloc == null && getIt.isRegistered<DownloadsBloc>()) {
      _bloc = getIt<DownloadsBloc>();
      _ownsBloc = true;
    }
    _bloc?.add(WatchDownloadsStarted());
  }

  @override
  void dispose() {
    _tabController.dispose();
    if (_ownsBloc) _bloc?.close();
    super.dispose();
  }

  Future<void> _openRecord(DownloadedMediaRecord record) async {
    if (!getIt.isRegistered<DownloadsLocalDataSource>()) return;
    final localDataSource = getIt<DownloadsLocalDataSource>();
    final path = await localDataSource.resolveLocalPath(record);
    if (!mounted) return;
    if (path == null) {
      _showOpenError('downloads.file_missing');
      return;
    }

    if (record.type == DownloadedMediaType.video) {
      if (!getIt.isRegistered<OfflineVideoPlaybackService>()) return;
      try {
        final playbackFile = await getIt<OfflineVideoPlaybackService>()
            .preparePlayback(record);
        if (!mounted) return;
        await Navigator.of(context).pushNamed(
          '/course-video-player',
          arguments: CourseVideoPlayerParam(
            title: record.title ?? '',
            lessonLabel: record.lessonLabel ?? '',
            videoUrl: playbackFile.path,
            videoId: record.remoteId,
            startAt: Duration(seconds: record.lastPositionSeconds),
            isLocal: true,
            deleteLocalFileOnDispose: true,
          ),
        );
      } on OfflineVideoPlaybackException catch (error) {
        if (!mounted) return;
        _showOpenError(error.messageKey);
      } on Object {
        if (!mounted) return;
        _showOpenError('downloads.file_invalid');
      }
      return;
    }

    if (record.isPdf) {
      await Navigator.of(context).pushNamed(
        '/course-pdf-viewer',
        arguments: CoursePdfViewerParam(mediaKey: record.mediaKey),
      );
      return;
    }

    await OpenFilex.open(path);
  }

  void _showOpenError(String messageKey) {
    AppToast.showToast(
      context: context,
      message: messageKey.tr(),
      type: ToastificationType.error,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.brandDark,
      appBar: AppBar(
        title: Text(
          'downloads.title'.tr(),
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppTheme.screenMargin,
              8,
              AppTheme.screenMargin,
              0,
            ),
            child: DownloadsSegmentTabs(
              controller: _tabController,
              videosLabel: 'downloads.tab_videos'.tr(),
              filesLabel: 'downloads.tab_files'.tr(),
            ),
          ),
          Expanded(
            child: _bloc == null
                ? _DownloadsFallbackTabs(controller: _tabController)
                : BlocProvider.value(
                    value: _bloc!,
                    child: BlocBuilder<DownloadsBloc, DownloadsState>(
                      builder: (context, state) {
                        return TabBarView(
                          controller: _tabController,
                          children: [
                            _DownloadsPane(
                              records: state.videoRecords,
                              emptyMessageKey: 'downloads.empty_videos',
                              onOpen: _openRecord,
                            ),
                            _DownloadsPane(
                              records: state.fileRecords,
                              emptyMessageKey: 'downloads.empty_files',
                              onOpen: _openRecord,
                            ),
                          ],
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _DownloadsFallbackTabs extends StatelessWidget {
  const _DownloadsFallbackTabs({required this.controller});

  final TabController controller;

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: controller,
      children: const [
        _DownloadsEmptyPane(messageKey: 'downloads.empty_videos'),
        _DownloadsEmptyPane(messageKey: 'downloads.empty_files'),
      ],
    );
  }
}

class _DownloadsPane extends StatelessWidget {
  const _DownloadsPane({
    required this.records,
    required this.emptyMessageKey,
    required this.onOpen,
  });

  final List<DownloadedMediaRecord> records;
  final String emptyMessageKey;
  final Future<void> Function(DownloadedMediaRecord record) onOpen;

  @override
  Widget build(BuildContext context) {
    if (records.isEmpty) {
      return AppMotionSwitcher(
        child: _DownloadsEmptyPane(
          key: const ValueKey('downloads-empty'),
          messageKey: emptyMessageKey,
        ),
      );
    }

    final active = records
        .where((record) => record.status != DownloadStatus.completed)
        .toList();
    final completed = records
        .where((record) => record.status == DownloadStatus.completed)
        .toList();

    return AppMotionSwitcher(
      child: ListView(
        key: const ValueKey('downloads-content'),
        padding: const EdgeInsets.fromLTRB(
          AppTheme.screenMargin,
          24,
          AppTheme.screenMargin,
          32,
        ),
        children: [
          if (active.isNotEmpty) ...[
            DownloadSectionHeader(
              title: 'downloads.section_active'.tr(),
              icon: Icons.downloading_outlined,
            ),
            for (var i = 0; i < active.length; i++) ...[
              if (i > 0) const SizedBox(height: 12),
              _DownloadRecordTile(
                key: ValueKey(active[i].mediaKey),
                record: active[i],
                onOpen: onOpen,
              ),
            ],
          ],
          if (active.isNotEmpty && completed.isNotEmpty)
            const SizedBox(height: 28),
          if (completed.isNotEmpty) ...[
            DownloadSectionHeader(
              title: 'downloads.section_completed'.tr(),
              icon: Icons.offline_pin_outlined,
            ),
            for (var i = 0; i < completed.length; i++) ...[
              if (i > 0) const SizedBox(height: 12),
              _DownloadRecordTile(
                key: ValueKey(completed[i].mediaKey),
                record: completed[i],
                onOpen: onOpen,
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _DownloadRecordTile extends StatelessWidget {
  const _DownloadRecordTile({
    super.key,
    required this.record,
    required this.onOpen,
  });

  final DownloadedMediaRecord record;
  final Future<void> Function(DownloadedMediaRecord record) onOpen;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final completed = record.status == DownloadStatus.completed;
    final icon = record.type == DownloadedMediaType.video
        ? Icons.play_circle_outline
        : (record.isPdf
              ? Icons.picture_as_pdf_outlined
              : Icons.description_outlined);

    return AppPressable(
      enabled: completed,
      child: Material(
        color: colors.surfaceLight.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(AppTheme.radiusButton),
        child: InkWell(
          onTap: completed ? () => onOpen(record) : null,
          borderRadius: BorderRadius.circular(AppTheme.radiusButton),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(AppTheme.radiusInput),
                  ),
                  child: Icon(icon, color: colors.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        record.title ?? record.originalName ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium?.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _metaLabel(record),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.labelLarge?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      if (!completed) ...[
                        const SizedBox(height: 10),
                        DownloadProgressBar(
                          progress: record.progress,
                          active: record.status != DownloadStatus.paused,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _RecordActions(record: record, onOpen: onOpen),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _metaLabel(DownloadedMediaRecord record) {
    if (record.status == DownloadStatus.completed) {
      return formatCompletedMeta(
        bytes: record.sizeBytes,
        completedAt: record.completedAt,
      );
    }
    if (record.status == DownloadStatus.failed) {
      final errorMessage = sanitizeDownloadErrorMessage(record.errorMessage);
      if (errorMessage != null) return _localizedDownloadError(errorMessage);
      return 'downloads.status_failed'.tr();
    }
    if (record.status == DownloadStatus.encrypting ||
        record.status == DownloadStatus.expired) {
      return _statusLabel(record.status);
    }
    if (record.sizeBytes > 0) {
      return formatSizeOfTotal(
        downloadedBytes: record.downloadedBytes,
        totalBytes: record.sizeBytes,
      );
    }
    return _statusLabel(record.status);
  }
}

String _localizedDownloadError(String message) {
  return message.startsWith('downloads.') ? message.tr() : message;
}

class _RecordActions extends StatelessWidget {
  const _RecordActions({required this.record, required this.onOpen});

  final DownloadedMediaRecord record;
  final Future<void> Function(DownloadedMediaRecord record) onOpen;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<DownloadsBloc>();
    final colors = AppColors.of(context);
    final status = record.status;

    if (status == DownloadStatus.completed) {
      return AppMotionSwitcher(
        child: Row(
          key: const ValueKey('download-actions-completed'),
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'downloads.open'.tr(),
              onPressed: () => onOpen(record),
              style: IconButton.styleFrom(foregroundColor: colors.primary),
              icon: const Icon(Icons.open_in_new_outlined),
            ),
            IconButton(
              tooltip: 'downloads.delete'.tr(),
              onPressed: () => bloc.add(DeleteDownloadRequested(record)),
              style: IconButton.styleFrom(foregroundColor: colors.error),
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      );
    }

    if (status == DownloadStatus.failed ||
        status == DownloadStatus.canceled ||
        status == DownloadStatus.expired) {
      return AppMotionSwitcher(
        child: Row(
          key: const ValueKey('download-actions-retry'),
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'downloads.retry'.tr(),
              onPressed: () => bloc.add(RetryDownloadRequested(record)),
              style: IconButton.styleFrom(foregroundColor: colors.primary),
              icon: const Icon(Icons.refresh_outlined),
            ),
            IconButton(
              tooltip: 'downloads.delete'.tr(),
              onPressed: () => bloc.add(DeleteDownloadRequested(record)),
              style: IconButton.styleFrom(foregroundColor: colors.error),
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      );
    }

    if (status == DownloadStatus.encrypting) {
      return const AppMotionSwitcher(
        child: SizedBox(
          key: ValueKey('download-actions-encrypting'),
          width: 48,
        ),
      );
    }

    return AppMotionSwitcher(
      child: Row(
        key: ValueKey('download-actions-${record.status.name}'),
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: record.status == DownloadStatus.paused
                ? 'downloads.resume'.tr()
                : 'downloads.pause'.tr(),
            onPressed: () => bloc.add(
              record.status == DownloadStatus.paused
                  ? ResumeDownloadRequested(record)
                  : PauseDownloadRequested(record),
            ),
            style: IconButton.styleFrom(foregroundColor: colors.primary),
            icon: Icon(
              record.status == DownloadStatus.paused
                  ? Icons.play_arrow_outlined
                  : Icons.pause_outlined,
            ),
          ),
          IconButton(
            tooltip: 'downloads.cancel'.tr(),
            onPressed: () => bloc.add(CancelDownloadRequested(record)),
            style: IconButton.styleFrom(foregroundColor: colors.error),
            icon: const Icon(Icons.close_outlined),
          ),
        ],
      ),
    );
  }
}

class _DownloadsEmptyPane extends StatelessWidget {
  const _DownloadsEmptyPane({super.key, required this.messageKey});

  final String messageKey;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppTheme.screenMargin,
        24,
        AppTheme.screenMargin,
        32,
      ),
      children: [_EmptyState(message: messageKey.tr())],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Icon(
            Icons.folder_off_outlined,
            size: 64,
            color: colors.onSurfaceVariant.withValues(alpha: 0.4),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: colors.onSurfaceVariant.withValues(alpha: 0.4),
            ),
          ),
        ],
      ),
    );
  }
}

String _statusLabel(DownloadStatus status) {
  switch (status) {
    case DownloadStatus.queued:
      return 'downloads.status_queued'.tr();
    case DownloadStatus.running:
      return 'downloads.status_running'.tr();
    case DownloadStatus.paused:
      return 'downloads.status_paused'.tr();
    case DownloadStatus.completed:
      return 'downloads.status_completed'.tr();
    case DownloadStatus.failed:
      return 'downloads.status_failed'.tr();
    case DownloadStatus.canceled:
      return 'downloads.status_canceled'.tr();
    case DownloadStatus.encrypting:
      return 'downloads.status_encrypting'.tr();
    case DownloadStatus.expired:
      return 'downloads.status_expired'.tr();
  }
}
