import 'dart:io';

import 'package:dio/dio.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

class CourseFileOpenResult {
  const CourseFileOpenResult({required this.success, this.message});

  final bool success;
  final String? message;
}

abstract final class CourseFileLauncher {
  static Future<CourseFileOpenResult> downloadAndOpenUrl(
    String url,
    String fileName,
  ) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final coursesDir = Directory('${directory.path}/course_files');
      if (!await coursesDir.exists()) {
        await coursesDir.create(recursive: true);
      }

      final safeName = fileName.replaceAll(RegExp(r'[^\w.\-]'), '_');
      final outPath = '${coursesDir.path}/$safeName';
      final outFile = File(outPath);
      if (!await outFile.exists()) {
        await Dio().download(url, outPath);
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
