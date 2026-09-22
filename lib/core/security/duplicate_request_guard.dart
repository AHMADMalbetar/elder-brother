import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';

typedef RequestOperation<T> = Future<T> Function();

/// Coalesces identical user actions while one is running and for a short
/// cooldown after it succeeds. Failed transport attempts are removed
/// immediately so the application's existing retry behavior is preserved.
class DuplicateRequestGuard {
  DuplicateRequestGuard({
    this.cooldown = const Duration(seconds: 4),
    this.retention = const Duration(minutes: 1),
    this.maxEntries = 512,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final Duration cooldown;
  final Duration retention;
  final int maxEntries;
  final DateTime Function() _now;
  final Map<String, _RequestEntry> _entries = {};

  Future<T> run<T>({
    required String requestKey,
    required RequestOperation<T> operation,
  }) {
    final now = _now();
    _prune(now);

    final existing = _entries[requestKey];
    if (existing != null) {
      final elapsed = now.difference(existing.acceptedAt);
      if (existing.inFlight || elapsed < cooldown) {
        return existing.future.then((value) => value as T);
      }
      _entries.remove(requestKey);
    }

    final entry = _RequestEntry(acceptedAt: now);
    _entries[requestKey] = entry;
    final completer = Completer<Object?>();
    entry.future = completer.future;

    Future<T>.sync(operation).then(
      (value) {
        entry.inFlight = false;
        completer.complete(value);
      },
      onError: (Object error, StackTrace stackTrace) {
        entry.inFlight = false;
        if (identical(_entries[requestKey], entry)) {
          _entries.remove(requestKey);
        }
        completer.completeError(error, stackTrace);
      },
    );
    return entry.future.then((value) => value as T);
  }

  void clear() => _entries.clear();

  int get cacheSize => _entries.length;

  void _prune(DateTime now) {
    _entries.removeWhere(
      (_, entry) =>
          !entry.inFlight && now.difference(entry.acceptedAt) >= retention,
    );
    if (_entries.length < maxEntries) return;

    final removable =
        _entries.entries.where((entry) => !entry.value.inFlight).toList()..sort(
          (left, right) =>
              left.value.acceptedAt.compareTo(right.value.acceptedAt),
        );
    final removeCount = _entries.length - maxEntries + 1;
    for (final entry in removable.take(removeCount)) {
      _entries.remove(entry.key);
    }
  }
}

class _RequestEntry {
  _RequestEntry({required this.acceptedAt});

  final DateTime acceptedAt;
  late Future<Object?> future;
  bool inFlight = true;
}

abstract final class DuplicateRequestIdentity {
  static String build({
    required String method,
    required String path,
    Map<String, dynamic>? parameters,
    Object? body,
  }) {
    final normalizedPath = Uri.tryParse(path)?.path ?? path;
    final canonical = <String>[
      method.toUpperCase(),
      normalizedPath,
      _canonicalize(parameters ?? const <String, dynamic>{}),
      _canonicalize(body),
    ].join('\n');
    return sha256.convert(utf8.encode(canonical)).toString();
  }

  static String _canonicalize(Object? value) {
    if (value == null) return 'null';
    if (value is String || value is num || value is bool) {
      return jsonEncode(value);
    }
    if (value is DateTime) return jsonEncode(value.toUtc().toIso8601String());
    if (value is Map) {
      final entries =
          value.entries
              .map(
                (entry) =>
                    MapEntry(entry.key.toString(), _canonicalize(entry.value)),
              )
              .toList()
            ..sort((left, right) => left.key.compareTo(right.key));
      return '{${entries.map((entry) => '${jsonEncode(entry.key)}:${entry.value}').join(',')}}';
    }
    if (value is Set) {
      final values = value.map(_canonicalize).toList()..sort();
      return '[${values.join(',')}]';
    }
    if (value is Iterable) {
      return '[${value.map(_canonicalize).join(',')}]';
    }
    return jsonEncode(value.toString());
  }
}

abstract final class DuplicateRequestPolicy {
  static final List<RegExp> _excludedPaths = [
    RegExp(r'/health/?$'),
    RegExp(r'/devices/register/?$'),
    RegExp(r'/refresh/?$'),
    RegExp(r'/progress/?$'),
    RegExp(r'/token(?:/|-)refresh/?$'),
    RegExp(r'/(?:analytics|events|telemetry)(?:/|$)'),
  ];

  static bool shouldGuard({
    required String method,
    required String path,
    Object? body,
  }) {
    final normalizedMethod = method.toUpperCase();
    if (!const {'POST', 'PUT', 'PATCH', 'DELETE'}.contains(normalizedMethod)) {
      return false;
    }
    final normalizedPath =
        Uri.tryParse(path)?.path.toLowerCase() ?? path.toLowerCase();
    if (_excludedPaths.any((pattern) => pattern.hasMatch(normalizedPath))) {
      return false;
    }
    return !_containsTransferPayload(body);
  }

  static bool _containsTransferPayload(Object? value) {
    if (value is File ||
        value is Uint8List ||
        value is MultipartFile ||
        value is FormData) {
      return true;
    }
    if (value is Map) return value.values.any(_containsTransferPayload);
    if (value is Iterable) return value.any(_containsTransferPayload);
    return false;
  }
}
