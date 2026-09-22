import 'dart:io';

import 'package:path_provider/path_provider.dart';

class OfflineVideoPaths {
  Future<Directory> _root() async {
    final support = await getApplicationSupportDirectory();
    final root = Directory('${support.path}/offline_videos');
    if (!await root.exists()) await root.create(recursive: true);
    return root;
  }

  Future<File> temporaryPlainFile(String downloadId) async {
    final temp = await getTemporaryDirectory();
    return File('${temp.path}/$downloadId.download.mp4');
  }

  Future<File> encryptedFile(String downloadId) async {
    final root = await _root();
    return File('${root.path}/$downloadId.ev1');
  }

  Future<File> metadataFile() async {
    final root = await _root();
    return File('${root.path}/offline_downloads.json');
  }
}
