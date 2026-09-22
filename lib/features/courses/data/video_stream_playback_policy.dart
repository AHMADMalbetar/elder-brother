import 'dart:async';
import 'dart:io';

enum VideoStreamFailureAction {
  refreshPlaybackUrl,
  sourceMissing,
  genericError,
}

class VideoStreamPlaybackPolicy {
  bool _refreshAttempted = false;

  bool get refreshAttempted => _refreshAttempted;

  Future<VideoStreamFailureAction> actionForFailure({
    required String streamUrl,
    required Future<int?> Function(Uri uri) probe,
  }) async {
    final uri = Uri.tryParse(streamUrl);
    if (uri == null) return VideoStreamFailureAction.genericError;

    final statusCode = await probe(uri);
    if (statusCode == HttpStatus.forbidden && !_refreshAttempted) {
      _refreshAttempted = true;
      return VideoStreamFailureAction.refreshPlaybackUrl;
    }
    if (statusCode == HttpStatus.notFound) {
      return VideoStreamFailureAction.sourceMissing;
    }
    return VideoStreamFailureAction.genericError;
  }
}

bool shouldRefreshSignedVideoUrl(
  DateTime? expiresAt, {
  DateTime? now,
  Duration refreshWindow = const Duration(seconds: 30),
}) {
  if (expiresAt == null) return false;
  final currentTime = now ?? DateTime.now();
  return currentTime.isAfter(expiresAt.toLocal().subtract(refreshWindow));
}

String playerErrorKeyForStreamFailure(VideoStreamFailureAction action) {
  return action == VideoStreamFailureAction.sourceMissing
      ? 'courses.player_source_missing'
      : 'courses.player_error';
}

Future<int?> probeSignedVideoStreamStatus(
  Uri uri, {
  Duration timeout = const Duration(seconds: 8),
}) async {
  final client = HttpClient()..connectionTimeout = timeout;
  try {
    final request = await client.openUrl('HEAD', uri).timeout(timeout);
    final response = await request.close().timeout(timeout);
    final statusCode = response.statusCode;
    await response.drain<void>().timeout(timeout);
    return statusCode;
  } on Object {
    return null;
  } finally {
    client.close(force: true);
  }
}
