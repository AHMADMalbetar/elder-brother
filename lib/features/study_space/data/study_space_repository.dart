import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:isar_community/isar.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../auth/domain/auth_session.dart';
import '../domain/picked_study_file.dart';
import '../domain/study_space_models.dart';
import 'models/study_category_record.dart';
import 'models/study_file_record.dart';
import 'study_space_exceptions.dart';

@lazySingleton
class StudySpaceRepository {
  StudySpaceRepository(this._isar) : _storageRoot = null;

  StudySpaceRepository.withStorageRoot(this._isar, String storageRoot)
    : _storageRoot = storageRoot;

  final Isar _isar;
  final String? _storageRoot;
  static const _spaceDirectoryName = 'study_space';
  static const _uuid = Uuid();

  IsarCollection<StudyCategoryRecord> get _categories =>
      _isar.collection<StudyCategoryRecord>();

  IsarCollection<StudyFileRecord> get _files =>
      _isar.collection<StudyFileRecord>();

  String? get activeOwnerHash => AuthSession.activeOwnerHash;

  Stream<List<StudyCategorySummary>> watchCategories({String? ownerHash}) {
    final owner = ownerHash ?? activeOwnerHash;
    if (owner == null || owner.isEmpty) {
      return Stream<List<StudyCategorySummary>>.value(
        const [],
      ).asBroadcastStream();
    }
    return _categories
        .watchLazy(fireImmediately: true)
        .asyncMap((_) => getCategorySummaries(ownerHash: owner))
        .asBroadcastStream();
  }

  Future<List<StudyCategorySummary>> getCategorySummaries({
    String? ownerHash,
  }) async {
    final owner = ownerHash ?? activeOwnerHash;
    if (owner == null || owner.isEmpty) return const [];
    final categories = (await _categories.where().findAll())
        .where((record) => record.ownerHash == owner)
        .toList();
    final files = (await _files.where().findAll())
        .where((record) => record.ownerHash == owner)
        .toList();
    final counts = <int, int>{};
    for (final file in files) {
      counts.update(file.categoryId, (count) => count + 1, ifAbsent: () => 1);
    }
    categories.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return [
      for (final category in categories)
        StudyCategorySummary(
          record: category,
          fileCount: counts[category.id] ?? 0,
          lastUpdatedAt: category.updatedAt,
        ),
    ];
  }

  Future<StudyCategoryRecord> createCategory(
    String name, {
    String? ownerHash,
  }) async {
    final owner = _requireOwner(ownerHash);
    final normalized = name.trim();
    if (normalized.isEmpty) {
      throw const StudySpaceException('study_space.category_name_required');
    }
    final existing = await getCategorySummaries(ownerHash: owner);
    if (existing.any(
      (category) =>
          category.name.trim().toLowerCase() == normalized.toLowerCase(),
    )) {
      throw const DuplicateStudyCategoryException();
    }
    final now = DateTime.now();
    final record = StudyCategoryRecord()
      ..ownerHash = owner
      ..name = normalized
      ..createdAt = now
      ..updatedAt = now;
    await _isar.writeTxn(() => _categories.put(record));
    return record;
  }

  Future<void> renameCategory(
    int categoryId,
    String name, {
    String? ownerHash,
  }) async {
    final owner = _requireOwner(ownerHash);
    final record = await _ownedCategory(categoryId, owner);
    final normalized = name.trim();
    if (normalized.isEmpty) {
      throw const StudySpaceException('study_space.category_name_required');
    }
    final existing = await getCategorySummaries(ownerHash: owner);
    if (existing.any(
      (category) =>
          category.id != categoryId &&
          category.name.trim().toLowerCase() == normalized.toLowerCase(),
    )) {
      throw const DuplicateStudyCategoryException();
    }
    record
      ..name = normalized
      ..updatedAt = DateTime.now();
    await _isar.writeTxn(() => _categories.put(record));
  }

  Future<void> deleteCategory(int categoryId, {String? ownerHash}) async {
    final owner = _requireOwner(ownerHash);
    await _ownedCategory(categoryId, owner);
    final records = (await _files.where().findAll())
        .where(
          (file) => file.ownerHash == owner && file.categoryId == categoryId,
        )
        .toList();
    for (final record in records) {
      await _deleteStoredFile(record, owner);
    }
    await _isar.writeTxn(() async {
      await _files.deleteAll(records.map((record) => record.id).toList());
      await _categories.delete(categoryId);
    });
  }

  Future<List<StudyFileRecord>> getFiles(
    int categoryId, {
    String? query,
    String? ownerHash,
  }) async {
    final owner = _requireOwner(ownerHash);
    await _ownedCategory(categoryId, owner);
    final normalizedQuery = query?.trim().toLowerCase() ?? '';
    final extensionQuery = normalizedQuery.startsWith('.')
        ? normalizedQuery.substring(1)
        : normalizedQuery;
    final records = (await _files.where().findAll())
        .where(
          (file) =>
              file.ownerHash == owner &&
              file.categoryId == categoryId &&
              (normalizedQuery.isEmpty ||
                  file.originalName.toLowerCase().contains(normalizedQuery) ||
                  (file.extension?.toLowerCase().contains(extensionQuery) ??
                      false)),
        )
        .toList();
    records.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return records;
  }

  Stream<List<StudyFileRecord>> watchFiles(
    int categoryId, {
    String? query,
    String? ownerHash,
  }) {
    final owner = ownerHash ?? activeOwnerHash;
    if (owner == null || owner.isEmpty) {
      return Stream<List<StudyFileRecord>>.value(const []).asBroadcastStream();
    }
    return _files
        .watchLazy(fireImmediately: true)
        .asyncMap((_) => getFiles(categoryId, query: query, ownerHash: owner))
        .asBroadcastStream();
  }

  Future<List<StudyFileRecord>> importFiles(
    List<PickedStudyFile> pickedFiles,
    int categoryId, {
    String? ownerHash,
  }) async {
    final owner = _requireOwner(ownerHash);
    final category = await _ownedCategory(categoryId, owner);
    if (pickedFiles.isEmpty) return const [];

    final destinationDirectory = await _ownerDirectory(owner);
    await destinationDirectory.create(recursive: true);
    final copiedPaths = <String>[];
    final records = <StudyFileRecord>[];
    try {
      for (final picked in pickedFiles) {
        if (!picked.hasSource || picked.originalName.trim().isEmpty) {
          throw const StudySpaceImportException();
        }
        final extension = p
            .extension(picked.originalName)
            .replaceFirst('.', '')
            .toLowerCase();
        final storedName =
            '${_uuid.v4()}${extension.isEmpty ? '' : '.$extension'}';
        final destination = File(p.join(destinationDirectory.path, storedName));
        if (picked.bytes != null) {
          await destination.writeAsBytes(picked.bytes!, flush: true);
        } else {
          final sourcePath = picked.sourcePath;
          if (sourcePath == null || !await File(sourcePath).exists()) {
            throw const StudySpaceImportException();
          }
          await File(sourcePath).copy(destination.path);
        }
        copiedPaths.add(destination.path);
        final now = DateTime.now();
        records.add(
          StudyFileRecord()
            ..ownerHash = owner
            ..categoryId = categoryId
            ..originalName = picked.originalName.trim()
            ..storedName = storedName
            ..extension = extension.isEmpty ? null : extension
            ..mimeType = picked.mimeType
            ..sizeBytes = await destination.length()
            ..createdAt = now
            ..updatedAt = now,
        );
      }
      await _isar.writeTxn(() async {
        await _files.putAll(records);
        category.updatedAt = DateTime.now();
        await _categories.put(category);
      });
      return records;
    } catch (error) {
      for (final path in copiedPaths) {
        try {
          await File(path).delete();
        } on Object {
          // Best effort cleanup; the original import failure is more useful.
        }
      }
      if (error is StudySpaceException) rethrow;
      throw StudySpaceImportException(error);
    }
  }

  Future<void> moveFile(int fileId, int categoryId, {String? ownerHash}) async {
    final owner = _requireOwner(ownerHash);
    final record = await _ownedFile(fileId, owner);
    final oldCategory = await _ownedCategory(record.categoryId, owner);
    final newCategory = await _ownedCategory(categoryId, owner);
    record
      ..categoryId = categoryId
      ..updatedAt = DateTime.now();
    await _isar.writeTxn(() async {
      await _files.put(record);
      final now = DateTime.now();
      oldCategory.updatedAt = now;
      newCategory.updatedAt = now;
      await _categories.put(oldCategory);
      if (newCategory.id != oldCategory.id) {
        await _categories.put(newCategory);
      }
    });
  }

  Future<void> deleteFile(int fileId, {String? ownerHash}) async {
    final owner = _requireOwner(ownerHash);
    final record = await _ownedFile(fileId, owner);
    final category = await _ownedCategory(record.categoryId, owner);
    await _deleteStoredFile(record, owner);
    await _isar.writeTxn(() async {
      await _files.delete(record.id);
      category.updatedAt = DateTime.now();
      await _categories.put(category);
    });
  }

  Future<String> filePath(StudyFileRecord record) => resolveFilePath(record);

  Future<StudyFileRecord> getFile(int fileId, {String? ownerHash}) async {
    final owner = _requireOwner(ownerHash);
    return _ownedFile(fileId, owner);
  }

  Future<void> saveFile(StudyFileRecord record, {String? ownerHash}) async {
    final owner = _requireOwner(ownerHash);
    final current = await _ownedFile(record.id, owner);
    if (current.ownerHash != record.ownerHash) {
      throw const StudySpaceException('study_space.file_not_found');
    }
    await _isar.writeTxn(() => _files.put(record));
  }

  Future<String> resolveFilePath(StudyFileRecord record) async {
    final directory = await _ownerDirectory(record.ownerHash);
    return p.join(directory.path, record.storedName);
  }

  Future<OpenResult> openFile(StudyFileRecord record) async {
    final owned = await getFile(record.id, ownerHash: record.ownerHash);
    final path = await resolveFilePath(owned);
    if (!await File(path).exists()) {
      throw const StudySpaceException('study_space.file_missing');
    }
    final result = await OpenFilex.open(path, type: owned.mimeType);
    if (result.type != ResultType.done) {
      throw StudySpaceException('study_space.open_failed', result.message);
    }
    return result;
  }

  String _requireOwner(String? ownerHash) {
    final owner = ownerHash ?? activeOwnerHash;
    if (owner == null || owner.isEmpty) {
      throw const StudySpaceUnauthenticatedException();
    }
    return owner;
  }

  Future<StudyCategoryRecord> _ownedCategory(int id, String owner) async {
    final record = await _categories.get(id);
    if (record == null || record.ownerHash != owner) {
      throw const StudySpaceException('study_space.category_not_found');
    }
    return record;
  }

  Future<StudyFileRecord> _ownedFile(int id, String owner) async {
    final record = await _files.get(id);
    if (record == null || record.ownerHash != owner) {
      throw const StudySpaceException('study_space.file_not_found');
    }
    return record;
  }

  Future<Directory> _ownerDirectory(String owner) async {
    final root = _storageRoot ?? (await getApplicationSupportDirectory()).path;
    return Directory(p.join(root, _spaceDirectoryName, owner));
  }

  Future<void> _deleteStoredFile(StudyFileRecord record, String owner) async {
    final directory = await _ownerDirectory(owner);
    final file = File(p.join(directory.path, record.storedName));
    if (await file.exists()) await file.delete();
  }
}
