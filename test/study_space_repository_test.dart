import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:elder_brother/features/auth/domain/auth_session.dart';
import 'package:elder_brother/features/study_space/data/models/study_category_record.dart';
import 'package:elder_brother/features/study_space/data/models/study_file_record.dart';
import 'package:elder_brother/features/study_space/data/study_space_exceptions.dart';
import 'package:elder_brother/features/study_space/data/study_space_repository.dart';
import 'package:elder_brother/features/study_space/domain/picked_study_file.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:path/path.dart' as p;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Isar.initializeIsarCore(
      libraries: {Abi.current(): await _isarCoreLibraryPath()},
    );
  });

  test('normalizes Syrian phone formats to one owner hash', () {
    final international = AuthSession.ownerHashForPhone('+963 900 000 000');
    final local = AuthSession.ownerHashForPhone('0900000000');
    final bare = AuthSession.ownerHashForPhone('900000000');

    expect(international, isNotEmpty);
    expect(local, international);
    expect(bare, international);
  });

  test(
    'creates categories, imports atomically, counts, and isolates owners',
    () async {
      final root = await Directory.systemTemp.createTemp('study-space-test');
      final isar = await Isar.open(
        [StudyCategoryRecordSchema, StudyFileRecordSchema],
        directory: root.path,
        name: 'study_${DateTime.now().microsecondsSinceEpoch}',
        inspector: false,
      );
      addTearDown(() async {
        if (isar.isOpen) await isar.close(deleteFromDisk: true);
        if (await root.exists()) await root.delete(recursive: true);
      });

      final repository = StudySpaceRepository.withStorageRoot(isar, root.path);
      final firstSource = File(p.join(root.path, 'biology.pdf'))
        ..writeAsBytesSync(<int>[1, 2, 3]);
      final secondSource = File(p.join(root.path, 'notes.txt'))
        ..writeAsBytesSync(<int>[4, 5]);

      final category = await repository.createCategory(
        'Biology',
        ownerHash: 'a',
      );
      await repository.createCategory('Biology', ownerHash: 'b');
      await expectLater(
        repository.createCategory(' biology ', ownerHash: 'a'),
        throwsA(isA<DuplicateStudyCategoryException>()),
      );

      final imported = await repository.importFiles(
        [
          PickedStudyFile(
            originalName: 'biology.pdf',
            sizeBytes: 3,
            sourcePath: firstSource.path,
            mimeType: 'application/pdf',
          ),
          PickedStudyFile(
            originalName: 'notes.txt',
            sizeBytes: 2,
            sourcePath: secondSource.path,
          ),
        ],
        category.id,
        ownerHash: 'a',
      );
      expect(imported, hasLength(2));
      expect(
        await repository.getFiles(category.id, ownerHash: 'a'),
        hasLength(2),
      );
      expect(
        await repository.getCategorySummaries(ownerHash: 'b'),
        hasLength(1),
      );
      await expectLater(
        repository.getFiles(category.id, ownerHash: 'b'),
        throwsA(isA<StudySpaceException>()),
      );

      final sourceAfterImport = await repository.resolveFilePath(
        imported.first,
      );
      expect(await File(sourceAfterImport).exists(), isTrue);
      expect(sourceAfterImport, contains(p.join('study_space', 'a')));

      await repository.moveFile(imported.first.id, category.id, ownerHash: 'a');
      await repository.deleteFile(imported.first.id, ownerHash: 'a');
      expect(await File(sourceAfterImport).exists(), isFalse);
      expect(
        await repository.getFiles(category.id, ownerHash: 'a'),
        hasLength(1),
      );

      await repository.deleteCategory(category.id, ownerHash: 'a');
      expect(await repository.getCategorySummaries(ownerHash: 'a'), isEmpty);
    },
  );

  test('failed import removes partial copies and records', () async {
    final root = await Directory.systemTemp.createTemp('study-space-atomic');
    final isar = await Isar.open(
      [StudyCategoryRecordSchema, StudyFileRecordSchema],
      directory: root.path,
      name: 'study_${DateTime.now().microsecondsSinceEpoch}',
      inspector: false,
    );
    addTearDown(() async {
      if (isar.isOpen) await isar.close(deleteFromDisk: true);
      if (await root.exists()) await root.delete(recursive: true);
    });

    final repository = StudySpaceRepository.withStorageRoot(isar, root.path);
    final category = await repository.createCategory('Notes', ownerHash: 'a');
    final valid = File(p.join(root.path, 'valid.txt'))
      ..writeAsStringSync('valid');

    await expectLater(
      repository.importFiles(
        [
          PickedStudyFile(
            originalName: 'valid.txt',
            sizeBytes: 5,
            sourcePath: valid.path,
          ),
          const PickedStudyFile(
            originalName: 'missing.txt',
            sizeBytes: 10,
            sourcePath: 'missing-file-does-not-exist',
          ),
        ],
        category.id,
        ownerHash: 'a',
      ),
      throwsA(isA<StudySpaceImportException>()),
    );

    expect(await repository.getFiles(category.id, ownerHash: 'a'), isEmpty);
    final ownerDirectory = Directory(p.join(root.path, 'study_space', 'a'));
    final storedFiles = await ownerDirectory.exists()
        ? await ownerDirectory.list().toList()
        : <FileSystemEntity>[];
    expect(storedFiles, isEmpty);
  });
}

Future<String> _isarCoreLibraryPath() async {
  final packageConfigFile = File('.dart_tool/package_config.json').absolute;
  final packageConfig = jsonDecode(await packageConfigFile.readAsString());
  final packages = packageConfig['packages'] as List<dynamic>;
  final flutterLibsPackage = packages.cast<Map<String, dynamic>>().firstWhere(
    (package) => package['name'] == 'isar_community_flutter_libs',
  );
  final rootUri = Uri.parse(flutterLibsPackage['rootUri'] as String);
  final resolvedRootUri = rootUri.isAbsolute
      ? rootUri
      : packageConfigFile.parent.uri.resolveUri(rootUri);
  final rootPath = resolvedRootUri.toFilePath(windows: Platform.isWindows);

  if (Platform.isWindows) return p.join(rootPath, 'windows', 'libisar.dll');
  if (Platform.isLinux) return p.join(rootPath, 'linux', 'libisar.so');
  if (Platform.isMacOS) return p.join(rootPath, 'macos', 'libisar.dylib');
  throw UnsupportedError(
    'Unsupported Isar test platform: ${Platform.operatingSystem}',
  );
}
