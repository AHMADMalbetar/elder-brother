import 'dart:async';

import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../courses/view/course_video_player_screen.dart';
import '../../protected_video/domain/offline_video_record.dart';
import '../../protected_video/services/offline_download_manager.dart';
import '../../protected_video/services/protected_video_error_message.dart';
import '../data/mock_downloads.dart';
import 'widgets/completed_file_card.dart';
import 'widgets/download_section_header.dart';
import 'widgets/downloading_file_card.dart';
import 'widgets/downloads_segment_tabs.dart';

class DownloadsTabContent extends StatefulWidget {
  const DownloadsTabContent({super.key});

  @override
  State<DownloadsTabContent> createState() => _DownloadsTabContentState();
}

class _DownloadsTabContentState extends State<DownloadsTabContent>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final OfflineDownloadManager _manager;
  late List<MockFileDownload> _files;
  List<OfflineVideoRecord> _records = const <OfflineVideoRecord>[];
  bool _loading = true;
  Timer? _reloadThrottle;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _files = MockDownloads.initialFiles();
    _manager = getIt<OfflineDownloadManager>()..addListener(_onManagerChanged);
    unawaited(_reload());
    unawaited(_manager.synchronize());
  }

  @override
  void dispose() {
    _manager.removeListener(_onManagerChanged);
    _reloadThrottle?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  void _onManagerChanged() {
    if (mounted) setState(() {});
    if (_reloadThrottle?.isActive == true) return;
    _reloadThrottle = Timer(const Duration(milliseconds: 250), () {
      _reloadThrottle = null;
      unawaited(_reload());
    });
  }

  Future<void> _reload() async {
    final records = await _manager.localStore.all();
    if (!mounted) return;
    setState(() {
      _records = records;
      _loading = false;
    });
  }

  Future<void> _play(OfflineVideoRecord record) async {
    try {
      if (!mounted) return;
      context.pushRoute(
        '/course-video-player',
        arguments: CourseVideoPlayerParam(
          title: record.title,
          lessonLabel: record.title,
          offlineDownloadId: record.downloadId,
        ),
      );
    } catch (error) {
      if (!mounted) return;
      AppToast.showToast(
        context: context,
        message: protectedVideoErrorMessage(error),
        type: ToastificationType.error,
      );
    }
  }

  Future<void> _delete(OfflineVideoRecord record) async {
    try {
      await _manager.deleteByUser(record.downloadId);
    } catch (error) {
      if (!mounted) return;
      AppToast.showToast(
        context: context,
        message: protectedVideoErrorMessage(error),
        type: ToastificationType.error,
      );
    }
  }

  void _toggleFile(String id) {
    setState(() {
      _files = _files.map((item) {
        if (item.id != id) return item;
        if (item.status == DownloadStatus.downloading) {
          return item.copyWith(status: DownloadStatus.paused, speedMBps: null);
        }
        if (item.status == DownloadStatus.paused) {
          return item.copyWith(
            status: DownloadStatus.downloading,
            speedMBps: item.speedMBps ?? 1,
          );
        }
        return item;
      }).toList(growable: false);
    });
  }

  void _removeFile(String id) {
    setState(() => _files = _files.where((item) => item.id != id).toList());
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
            child: TabBarView(
              controller: _tabController,
              children: [
                _ProtectedVideosPane(
                  loading: _loading,
                  records: _records,
                  manager: _manager,
                  onPlay: _play,
                  onDelete: _delete,
                ),
                _FilesPane(
                  files: _files,
                  onTogglePause: _toggleFile,
                  onDelete: _removeFile,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProtectedVideosPane extends StatelessWidget {
  const _ProtectedVideosPane({
    required this.loading,
    required this.records,
    required this.manager,
    required this.onPlay,
    required this.onDelete,
  });

  final bool loading;
  final List<OfflineVideoRecord> records;
  final OfflineDownloadManager manager;
  final ValueChanged<OfflineVideoRecord> onPlay;
  final ValueChanged<OfflineVideoRecord> onDelete;

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());
    if (records.isEmpty) {
      return _EmptyState(message: 'downloads.empty_videos'.tr());
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppTheme.screenMargin,
        24,
        AppTheme.screenMargin,
        32,
      ),
      itemCount: records.length,
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final record = records[index];
        return _ProtectedVideoCard(
          record: record,
          progress: manager.progressForVideo(record.videoId),
          onPlay: record.isPlayable ? () => onPlay(record) : null,
          onDelete: () => onDelete(record),
        );
      },
    );
  }
}

class _ProtectedVideoCard extends StatelessWidget {
  const _ProtectedVideoCard({
    required this.record,
    required this.progress,
    required this.onPlay,
    required this.onDelete,
  });

  final OfflineVideoRecord record;
  final double? progress;
  final VoidCallback? onPlay;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final status = _statusLabel(record.status);
    final expiry = MaterialLocalizations.of(context).formatMediumDate(
      record.offlineExpiresAt.toLocal(),
    );

    return Card(
      color: colors.surfaceLight.withValues(alpha: 0.9),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  record.isPlayable
                      ? Icons.enhanced_encryption_outlined
                      : Icons.downloading_outlined,
                  color: record.revokeReason == null
                      ? colors.primary
                      : colors.error,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    record.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: colors.textPrimary,
                        ),
                  ),
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete_outline),
                  color: colors.error,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              '${'downloads.status'.tr()}: $status',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              '${'downloads.offline_expiry'.tr()}: $expiry',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
            if (record.revokeReason != null) ...[
              const SizedBox(height: 6),
              Text(
                _revocationLabel(record.revokeReason!),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.error,
                    ),
              ),
            ],
            if (record.lastError != null &&
                record.revokeReason == null &&
                (record.status == OfflineDownloadStatus.awaitingCompletionSync ||
                    record.pendingServerDelete)) ...[
              const SizedBox(height: 6),
              Text(
                'downloads.sync_pending'.tr(),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.error,
                    ),
              ),
            ],
            if (progress != null) ...[
              const SizedBox(height: 12),
              LinearProgressIndicator(value: progress!.clamp(0.0, 1.0).toDouble()),
            ],
            const SizedBox(height: 12),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: FilledButton.icon(
                onPressed: onPlay,
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text('downloads.play_offline'.tr()),
              ),
            ),
          ],
        ),
      ),
    );
  }


  String _revocationLabel(String reason) {
    switch (reason.toLowerCase()) {
      case 'subscription_expired':
        return 'downloads.reason_subscription_expired'.tr();
      case 'device_revoked':
        return 'downloads.reason_device_revoked'.tr();
      case 'account_disabled':
        return 'downloads.reason_account_disabled'.tr();
      case 'subscription_revoked':
        return 'downloads.reason_subscription_revoked'.tr();
      case 'user_deleted':
        return 'downloads.reason_user_deleted'.tr();
      default:
        return 'downloads.reason_revoked'.tr();
    }
  }

  String _statusLabel(String status) {
    switch (status) {
      case OfflineDownloadStatus.downloading:
        return 'downloads.state_downloading'.tr();
      case OfflineDownloadStatus.verifying:
        return 'downloads.state_verifying'.tr();
      case OfflineDownloadStatus.encrypting:
        return 'downloads.state_encrypting'.tr();
      case OfflineDownloadStatus.awaitingCompletionSync:
        return 'downloads.state_syncing'.tr();
      case OfflineDownloadStatus.completed:
        return 'downloads.state_ready'.tr();
      case OfflineDownloadStatus.refreshing:
        return 'downloads.state_refreshing'.tr();
      case OfflineDownloadStatus.revoked:
        return 'downloads.state_revoked'.tr();
      case OfflineDownloadStatus.failed:
        return 'downloads.state_failed'.tr();
      case OfflineDownloadStatus.deleting:
        return 'downloads.state_deleting'.tr();
      default:
        return status;
    }
  }
}

class _FilesPane extends StatelessWidget {
  const _FilesPane({
    required this.files,
    required this.onTogglePause,
    required this.onDelete,
  });

  final List<MockFileDownload> files;
  final ValueChanged<String> onTogglePause;
  final ValueChanged<String> onDelete;

  @override
  Widget build(BuildContext context) {
    final downloading = files
        .where((file) => file.status != DownloadStatus.completed)
        .toList();
    final completed = files
        .where((file) => file.status == DownloadStatus.completed)
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppTheme.screenMargin,
        24,
        AppTheme.screenMargin,
        32,
      ),
      children: [
        if (downloading.isNotEmpty) ...[
          DownloadSectionHeader(
            title: 'downloads.section_downloading'.tr(),
            icon: Icons.downloading,
          ),
          ...downloading.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: DownloadingFileCard(
                item: item,
                onTogglePause: () => onTogglePause(item.id),
                onCancel: () => onDelete(item.id),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
        if (completed.isNotEmpty) ...[
          DownloadSectionHeader(
            title: 'downloads.section_completed'.tr(),
            icon: Icons.check_circle,
          ),
          ...completed.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CompletedFileCard(
                item: item,
                onDelete: () => onDelete(item.id),
              ),
            ),
          ),
        ],
        if (files.isEmpty) _EmptyState(message: 'downloads.empty_files'.tr()),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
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
                    color: colors.onSurfaceVariant.withValues(alpha: 0.6),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
