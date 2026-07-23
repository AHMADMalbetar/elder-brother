import 'dart:io';

import 'package:flutter/services.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

import '../data/mock_course_details.dart';

class CourseFileOpenResult {
  const CourseFileOpenResult({
    required this.success,
    this.message,
  });

  final bool success;
  final String? message;
}

/// Copies a bundled mock file to app documents, then opens it with [OpenFilex].
abstract final class CourseFileLauncher {
  static Future<CourseFileOpenResult> downloadAndOpen(
    MockCourseFile file,
  ) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final coursesDir = Directory('${directory.path}/course_files');
      if (!await coursesDir.exists()) {
        await coursesDir.create(recursive: true);
      }

      final outPath = '${coursesDir.path}/${file.outputFileName}';
      final outFile = File(outPath);
      if (!await outFile.exists()) {
        final data = await rootBundle.load(file.assetPath);
        await outFile.writeAsBytes(
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
          flush: true,
        );
      }

      final result = await OpenFilex.open(outPath);
      final ok = result.type == ResultType.done;
      return CourseFileOpenResult(
        success: ok,
        message: ok ? null : result.message,
      );
    } catch (e) {
      return CourseFileOpenResult(success: false, message: e.toString());
    }
  }
}
