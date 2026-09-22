import 'dart:typed_data';

/// Platform-neutral result used by both the file picker and image picker.
class PickedStudyFile {
  const PickedStudyFile({
    required this.originalName,
    required this.sizeBytes,
    this.sourcePath,
    this.bytes,
    this.mimeType,
  });

  final String originalName;
  final int sizeBytes;
  final String? sourcePath;
  final Uint8List? bytes;
  final String? mimeType;

  bool get hasSource => sourcePath != null || bytes != null;
}
