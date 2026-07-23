import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../data/mock_downloads.dart';
import 'widgets/completed_file_card.dart';
import 'widgets/completed_video_card.dart';
import 'widgets/download_section_header.dart';
import 'widgets/downloading_file_card.dart';
import 'widgets/downloading_video_card.dart';
import 'widgets/downloads_segment_tabs.dart';

class DownloadsTabContent extends StatefulWidget {
  const DownloadsTabContent({super.key});

  @override
  State<DownloadsTabContent> createState() => _DownloadsTabContentState();
}

class _DownloadsTabContentState extends State<DownloadsTabContent>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late List<MockVideoDownload> _videos;
  late List<MockFileDownload> _files;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _videos = MockDownloads.initialVideos();
    _files = MockDownloads.initialFiles();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleVideo(String id) {
    setState(() {
      _videos = _videos.map((item) {
        if (item.id != id) return item;
        if (item.status == DownloadStatus.downloading) {
          return item.copyWith(status: DownloadStatus.paused);
        }
        if (item.status == DownloadStatus.paused) {
          return item.copyWith(
            status: DownloadStatus.downloading,
            speedMBps: item.speedMBps ?? 1.5,
          );
        }
        return item;
      }).toList();
    });
  }

  void _cancelVideo(String id) {
    setState(() {
      _videos = _videos.where((item) => item.id != id).toList();
    });
  }

  void _deleteVideo(String id) {
    setState(() {
      _videos = _videos.where((item) => item.id != id).toList();
    });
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
            speedMBps: item.speedMBps ?? 1.0,
          );
        }
        return item;
      }).toList();
    });
  }

  void _cancelFile(String id) {
    setState(() {
      _files = _files.where((item) => item.id != id).toList();
    });
  }

  void _deleteFile(String id) {
    setState(() {
      _files = _files.where((item) => item.id != id).toList();
    });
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
                _VideosPane(
                  videos: _videos,
                  onTogglePause: _toggleVideo,
                  onCancel: _cancelVideo,
                  onDelete: _deleteVideo,
                ),
                _FilesPane(
                  files: _files,
                  onTogglePause: _toggleFile,
                  onCancel: _cancelFile,
                  onDelete: _deleteFile,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VideosPane extends StatelessWidget {
  const _VideosPane({
    required this.videos,
    required this.onTogglePause,
    required this.onCancel,
    required this.onDelete,
  });

  final List<MockVideoDownload> videos;
  final ValueChanged<String> onTogglePause;
  final ValueChanged<String> onCancel;
  final ValueChanged<String> onDelete;

  @override
  Widget build(BuildContext context) {
    final downloading = videos
        .where((v) => v.status != DownloadStatus.completed)
        .toList();
    final completed = videos
        .where((v) => v.status == DownloadStatus.completed)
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
              child: DownloadingVideoCard(
                item: item,
                onTogglePause: () => onTogglePause(item.id),
                onCancel: () => onCancel(item.id),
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
              child: CompletedVideoCard(
                item: item,
                onDelete: () => onDelete(item.id),
              ),
            ),
          ),
        ],
        if (downloading.isEmpty && completed.isEmpty)
          _EmptyState(message: 'downloads.empty_videos'.tr()),
      ],
    );
  }
}

class _FilesPane extends StatelessWidget {
  const _FilesPane({
    required this.files,
    required this.onTogglePause,
    required this.onCancel,
    required this.onDelete,
  });

  final List<MockFileDownload> files;
  final ValueChanged<String> onTogglePause;
  final ValueChanged<String> onCancel;
  final ValueChanged<String> onDelete;

  @override
  Widget build(BuildContext context) {
    final downloading = files
        .where((f) => f.status != DownloadStatus.completed)
        .toList();
    final completed = files
        .where((f) => f.status == DownloadStatus.completed)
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
                onCancel: () => onCancel(item.id),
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
        if (downloading.isEmpty && completed.isEmpty)
          _EmptyState(message: 'downloads.empty_files'.tr()),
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
