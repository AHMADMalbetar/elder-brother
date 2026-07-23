import 'package:easy_localization/easy_localization.dart';

String formatDownloadMb(num bytes) {
  final mb = bytes / (1024 * 1024);
  if (mb >= 10) {
    return 'downloads.size_mb'.tr(args: [mb.round().toString()]);
  }
  final fixed = mb == mb.roundToDouble()
      ? mb.round().toString()
      : mb.toStringAsFixed(1);
  return 'downloads.size_mb'.tr(args: [fixed]);
}

String formatSizeOfTotal({
  required int downloadedBytes,
  required int totalBytes,
}) {
  return 'downloads.size_of_total'.tr(
    args: [formatDownloadMb(downloadedBytes), formatDownloadMb(totalBytes)],
  );
}

String formatProgressStatus({
  required double progress,
  required bool paused,
  double? speedMBps,
}) {
  final percent = (progress * 100).round().toString();
  if (paused) {
    return 'downloads.progress_paused'.tr(args: [percent]);
  }
  final speed = speedMBps?.toStringAsFixed(1) ?? '0';
  return 'downloads.progress_speed'.tr(args: [percent, speed]);
}

String formatCompletedMeta({
  required int bytes,
  required DateTime? completedAt,
}) {
  final size = formatDownloadMb(bytes);
  final relative = formatRelativeTime(completedAt);
  return 'downloads.completed_meta'.tr(args: [size, relative]);
}

String formatRelativeTime(DateTime? completedAt) {
  if (completedAt == null) return '';
  final days = DateTime.now().difference(completedAt).inDays;
  if (days >= 7) {
    final weeks = (days / 7).floor();
    if (weeks <= 1) return 'downloads.relative_week_ago'.tr();
    return 'downloads.relative_weeks_ago'.tr(args: [weeks.toString()]);
  }
  if (days <= 1) return 'downloads.relative_day_ago'.tr();
  return 'downloads.relative_days_ago'.tr(args: [days.toString()]);
}
