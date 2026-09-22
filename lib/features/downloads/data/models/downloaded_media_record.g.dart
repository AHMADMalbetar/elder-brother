// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'downloaded_media_record.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetDownloadedMediaRecordCollection on Isar {
  IsarCollection<DownloadedMediaRecord> get downloadedMediaRecords =>
      this.collection();
}

const DownloadedMediaRecordSchema = CollectionSchema(
  name: r'DownloadedMediaRecord',
  id: 1139354361646834706,
  properties: {
    r'baseDirectory': PropertySchema(
      id: 0,
      name: r'baseDirectory',
      type: IsarType.string,
    ),
    r'checksum': PropertySchema(
      id: 1,
      name: r'checksum',
      type: IsarType.string,
    ),
    r'completedAt': PropertySchema(
      id: 2,
      name: r'completedAt',
      type: IsarType.dateTime,
    ),
    r'completionAckPending': PropertySchema(
      id: 3,
      name: r'completionAckPending',
      type: IsarType.bool,
    ),
    r'courseId': PropertySchema(id: 4, name: r'courseId', type: IsarType.long),
    r'courseTitle': PropertySchema(
      id: 5,
      name: r'courseTitle',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 6,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'directory': PropertySchema(
      id: 7,
      name: r'directory',
      type: IsarType.string,
    ),
    r'downloadedBytes': PropertySchema(
      id: 8,
      name: r'downloadedBytes',
      type: IsarType.long,
    ),
    r'durationSeconds': PropertySchema(
      id: 9,
      name: r'durationSeconds',
      type: IsarType.long,
    ),
    r'encryptedSha256': PropertySchema(
      id: 10,
      name: r'encryptedSha256',
      type: IsarType.string,
    ),
    r'encryptedSizeBytes': PropertySchema(
      id: 11,
      name: r'encryptedSizeBytes',
      type: IsarType.long,
    ),
    r'encryptionAlgorithm': PropertySchema(
      id: 12,
      name: r'encryptionAlgorithm',
      type: IsarType.string,
    ),
    r'errorMessage': PropertySchema(
      id: 13,
      name: r'errorMessage',
      type: IsarType.string,
    ),
    r'extension': PropertySchema(
      id: 14,
      name: r'extension',
      type: IsarType.string,
    ),
    r'filename': PropertySchema(
      id: 15,
      name: r'filename',
      type: IsarType.string,
    ),
    r'hmacBase64': PropertySchema(
      id: 16,
      name: r'hmacBase64',
      type: IsarType.string,
    ),
    r'lastPositionSeconds': PropertySchema(
      id: 17,
      name: r'lastPositionSeconds',
      type: IsarType.long,
    ),
    r'lessonLabel': PropertySchema(
      id: 18,
      name: r'lessonLabel',
      type: IsarType.string,
    ),
    r'licenseRevoked': PropertySchema(
      id: 19,
      name: r'licenseRevoked',
      type: IsarType.bool,
    ),
    r'mediaKey': PropertySchema(
      id: 20,
      name: r'mediaKey',
      type: IsarType.string,
    ),
    r'mimeType': PropertySchema(
      id: 21,
      name: r'mimeType',
      type: IsarType.string,
    ),
    r'nonceBase64': PropertySchema(
      id: 22,
      name: r'nonceBase64',
      type: IsarType.string,
    ),
    r'offlineExpiresAt': PropertySchema(
      id: 23,
      name: r'offlineExpiresAt',
      type: IsarType.dateTime,
    ),
    r'originalName': PropertySchema(
      id: 24,
      name: r'originalName',
      type: IsarType.string,
    ),
    r'passwordCipherText': PropertySchema(
      id: 25,
      name: r'passwordCipherText',
      type: IsarType.string,
    ),
    r'passwordMac': PropertySchema(
      id: 26,
      name: r'passwordMac',
      type: IsarType.string,
    ),
    r'passwordNonce': PropertySchema(
      id: 27,
      name: r'passwordNonce',
      type: IsarType.string,
    ),
    r'passwordVersion': PropertySchema(
      id: 28,
      name: r'passwordVersion',
      type: IsarType.long,
    ),
    r'quality': PropertySchema(id: 29, name: r'quality', type: IsarType.string),
    r'refreshAfter': PropertySchema(
      id: 30,
      name: r'refreshAfter',
      type: IsarType.dateTime,
    ),
    r'refreshAttempts': PropertySchema(
      id: 31,
      name: r'refreshAttempts',
      type: IsarType.long,
    ),
    r'remoteId': PropertySchema(id: 32, name: r'remoteId', type: IsarType.long),
    r'serverDownloadId': PropertySchema(
      id: 33,
      name: r'serverDownloadId',
      type: IsarType.string,
    ),
    r'signature': PropertySchema(
      id: 34,
      name: r'signature',
      type: IsarType.string,
    ),
    r'sizeBytes': PropertySchema(
      id: 35,
      name: r'sizeBytes',
      type: IsarType.long,
    ),
    r'sourceSha256': PropertySchema(
      id: 36,
      name: r'sourceSha256',
      type: IsarType.string,
    ),
    r'status': PropertySchema(
      id: 37,
      name: r'status',
      type: IsarType.byte,
      enumMap: _DownloadedMediaRecordstatusEnumValueMap,
    ),
    r'storage': PropertySchema(id: 38, name: r'storage', type: IsarType.string),
    r'taskId': PropertySchema(id: 39, name: r'taskId', type: IsarType.string),
    r'title': PropertySchema(id: 40, name: r'title', type: IsarType.string),
    r'type': PropertySchema(
      id: 41,
      name: r'type',
      type: IsarType.byte,
      enumMap: _DownloadedMediaRecordtypeEnumValueMap,
    ),
    r'updatedAt': PropertySchema(
      id: 42,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'urlExpiresAt': PropertySchema(
      id: 43,
      name: r'urlExpiresAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _downloadedMediaRecordEstimateSize,
  serialize: _downloadedMediaRecordSerialize,
  deserialize: _downloadedMediaRecordDeserialize,
  deserializeProp: _downloadedMediaRecordDeserializeProp,
  idName: r'id',
  indexes: {
    r'mediaKey': IndexSchema(
      id: 1283343194331584075,
      name: r'mediaKey',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'mediaKey',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'remoteId': IndexSchema(
      id: 6301175856541681032,
      name: r'remoteId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'remoteId',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
    r'courseId': IndexSchema(
      id: -4937057111615935929,
      name: r'courseId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'courseId',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _downloadedMediaRecordGetId,
  getLinks: _downloadedMediaRecordGetLinks,
  attach: _downloadedMediaRecordAttach,
  version: '3.3.2',
);

int _downloadedMediaRecordEstimateSize(
  DownloadedMediaRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.baseDirectory;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.checksum;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.courseTitle;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.directory;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.encryptedSha256;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.encryptionAlgorithm;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.errorMessage;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.extension;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.filename;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.hmacBase64;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.lessonLabel;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.mediaKey.length * 3;
  {
    final value = object.mimeType;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.nonceBase64;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.originalName;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.passwordCipherText;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.passwordMac;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.passwordNonce;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.quality;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.serverDownloadId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.signature;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.sourceSha256;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.storage;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.taskId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.title;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _downloadedMediaRecordSerialize(
  DownloadedMediaRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.baseDirectory);
  writer.writeString(offsets[1], object.checksum);
  writer.writeDateTime(offsets[2], object.completedAt);
  writer.writeBool(offsets[3], object.completionAckPending);
  writer.writeLong(offsets[4], object.courseId);
  writer.writeString(offsets[5], object.courseTitle);
  writer.writeDateTime(offsets[6], object.createdAt);
  writer.writeString(offsets[7], object.directory);
  writer.writeLong(offsets[8], object.downloadedBytes);
  writer.writeLong(offsets[9], object.durationSeconds);
  writer.writeString(offsets[10], object.encryptedSha256);
  writer.writeLong(offsets[11], object.encryptedSizeBytes);
  writer.writeString(offsets[12], object.encryptionAlgorithm);
  writer.writeString(offsets[13], object.errorMessage);
  writer.writeString(offsets[14], object.extension);
  writer.writeString(offsets[15], object.filename);
  writer.writeString(offsets[16], object.hmacBase64);
  writer.writeLong(offsets[17], object.lastPositionSeconds);
  writer.writeString(offsets[18], object.lessonLabel);
  writer.writeBool(offsets[19], object.licenseRevoked);
  writer.writeString(offsets[20], object.mediaKey);
  writer.writeString(offsets[21], object.mimeType);
  writer.writeString(offsets[22], object.nonceBase64);
  writer.writeDateTime(offsets[23], object.offlineExpiresAt);
  writer.writeString(offsets[24], object.originalName);
  writer.writeString(offsets[25], object.passwordCipherText);
  writer.writeString(offsets[26], object.passwordMac);
  writer.writeString(offsets[27], object.passwordNonce);
  writer.writeLong(offsets[28], object.passwordVersion);
  writer.writeString(offsets[29], object.quality);
  writer.writeDateTime(offsets[30], object.refreshAfter);
  writer.writeLong(offsets[31], object.refreshAttempts);
  writer.writeLong(offsets[32], object.remoteId);
  writer.writeString(offsets[33], object.serverDownloadId);
  writer.writeString(offsets[34], object.signature);
  writer.writeLong(offsets[35], object.sizeBytes);
  writer.writeString(offsets[36], object.sourceSha256);
  writer.writeByte(offsets[37], object.status.index);
  writer.writeString(offsets[38], object.storage);
  writer.writeString(offsets[39], object.taskId);
  writer.writeString(offsets[40], object.title);
  writer.writeByte(offsets[41], object.type.index);
  writer.writeDateTime(offsets[42], object.updatedAt);
  writer.writeDateTime(offsets[43], object.urlExpiresAt);
}

DownloadedMediaRecord _downloadedMediaRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = DownloadedMediaRecord();
  object.baseDirectory = reader.readStringOrNull(offsets[0]);
  object.checksum = reader.readStringOrNull(offsets[1]);
  object.completedAt = reader.readDateTimeOrNull(offsets[2]);
  object.completionAckPending = reader.readBool(offsets[3]);
  object.courseId = reader.readLong(offsets[4]);
  object.courseTitle = reader.readStringOrNull(offsets[5]);
  object.createdAt = reader.readDateTime(offsets[6]);
  object.directory = reader.readStringOrNull(offsets[7]);
  object.downloadedBytes = reader.readLong(offsets[8]);
  object.durationSeconds = reader.readLong(offsets[9]);
  object.encryptedSha256 = reader.readStringOrNull(offsets[10]);
  object.encryptedSizeBytes = reader.readLong(offsets[11]);
  object.encryptionAlgorithm = reader.readStringOrNull(offsets[12]);
  object.errorMessage = reader.readStringOrNull(offsets[13]);
  object.extension = reader.readStringOrNull(offsets[14]);
  object.filename = reader.readStringOrNull(offsets[15]);
  object.hmacBase64 = reader.readStringOrNull(offsets[16]);
  object.id = id;
  object.lastPositionSeconds = reader.readLong(offsets[17]);
  object.lessonLabel = reader.readStringOrNull(offsets[18]);
  object.licenseRevoked = reader.readBool(offsets[19]);
  object.mediaKey = reader.readString(offsets[20]);
  object.mimeType = reader.readStringOrNull(offsets[21]);
  object.nonceBase64 = reader.readStringOrNull(offsets[22]);
  object.offlineExpiresAt = reader.readDateTimeOrNull(offsets[23]);
  object.originalName = reader.readStringOrNull(offsets[24]);
  object.passwordCipherText = reader.readStringOrNull(offsets[25]);
  object.passwordMac = reader.readStringOrNull(offsets[26]);
  object.passwordNonce = reader.readStringOrNull(offsets[27]);
  object.passwordVersion = reader.readLong(offsets[28]);
  object.quality = reader.readStringOrNull(offsets[29]);
  object.refreshAfter = reader.readDateTimeOrNull(offsets[30]);
  object.refreshAttempts = reader.readLong(offsets[31]);
  object.remoteId = reader.readLong(offsets[32]);
  object.serverDownloadId = reader.readStringOrNull(offsets[33]);
  object.signature = reader.readStringOrNull(offsets[34]);
  object.sizeBytes = reader.readLong(offsets[35]);
  object.sourceSha256 = reader.readStringOrNull(offsets[36]);
  object.status =
      _DownloadedMediaRecordstatusValueEnumMap[reader.readByteOrNull(
        offsets[37],
      )] ??
      DownloadStatus.queued;
  object.storage = reader.readStringOrNull(offsets[38]);
  object.taskId = reader.readStringOrNull(offsets[39]);
  object.title = reader.readStringOrNull(offsets[40]);
  object.type =
      _DownloadedMediaRecordtypeValueEnumMap[reader.readByteOrNull(
        offsets[41],
      )] ??
      DownloadedMediaType.video;
  object.updatedAt = reader.readDateTime(offsets[42]);
  object.urlExpiresAt = reader.readDateTimeOrNull(offsets[43]);
  return object;
}

P _downloadedMediaRecordDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (reader.readDateTime(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (reader.readLong(offset)) as P;
    case 10:
      return (reader.readStringOrNull(offset)) as P;
    case 11:
      return (reader.readLong(offset)) as P;
    case 12:
      return (reader.readStringOrNull(offset)) as P;
    case 13:
      return (reader.readStringOrNull(offset)) as P;
    case 14:
      return (reader.readStringOrNull(offset)) as P;
    case 15:
      return (reader.readStringOrNull(offset)) as P;
    case 16:
      return (reader.readStringOrNull(offset)) as P;
    case 17:
      return (reader.readLong(offset)) as P;
    case 18:
      return (reader.readStringOrNull(offset)) as P;
    case 19:
      return (reader.readBool(offset)) as P;
    case 20:
      return (reader.readString(offset)) as P;
    case 21:
      return (reader.readStringOrNull(offset)) as P;
    case 22:
      return (reader.readStringOrNull(offset)) as P;
    case 23:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 24:
      return (reader.readStringOrNull(offset)) as P;
    case 25:
      return (reader.readStringOrNull(offset)) as P;
    case 26:
      return (reader.readStringOrNull(offset)) as P;
    case 27:
      return (reader.readStringOrNull(offset)) as P;
    case 28:
      return (reader.readLong(offset)) as P;
    case 29:
      return (reader.readStringOrNull(offset)) as P;
    case 30:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 31:
      return (reader.readLong(offset)) as P;
    case 32:
      return (reader.readLong(offset)) as P;
    case 33:
      return (reader.readStringOrNull(offset)) as P;
    case 34:
      return (reader.readStringOrNull(offset)) as P;
    case 35:
      return (reader.readLong(offset)) as P;
    case 36:
      return (reader.readStringOrNull(offset)) as P;
    case 37:
      return (_DownloadedMediaRecordstatusValueEnumMap[reader.readByteOrNull(
                offset,
              )] ??
              DownloadStatus.queued)
          as P;
    case 38:
      return (reader.readStringOrNull(offset)) as P;
    case 39:
      return (reader.readStringOrNull(offset)) as P;
    case 40:
      return (reader.readStringOrNull(offset)) as P;
    case 41:
      return (_DownloadedMediaRecordtypeValueEnumMap[reader.readByteOrNull(
                offset,
              )] ??
              DownloadedMediaType.video)
          as P;
    case 42:
      return (reader.readDateTime(offset)) as P;
    case 43:
      return (reader.readDateTimeOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _DownloadedMediaRecordstatusEnumValueMap = {
  'queued': 0,
  'running': 1,
  'paused': 2,
  'completed': 3,
  'failed': 4,
  'canceled': 5,
  'encrypting': 6,
  'expired': 7,
};
const _DownloadedMediaRecordstatusValueEnumMap = {
  0: DownloadStatus.queued,
  1: DownloadStatus.running,
  2: DownloadStatus.paused,
  3: DownloadStatus.completed,
  4: DownloadStatus.failed,
  5: DownloadStatus.canceled,
  6: DownloadStatus.encrypting,
  7: DownloadStatus.expired,
};
const _DownloadedMediaRecordtypeEnumValueMap = {'video': 0, 'file': 1};
const _DownloadedMediaRecordtypeValueEnumMap = {
  0: DownloadedMediaType.video,
  1: DownloadedMediaType.file,
};

Id _downloadedMediaRecordGetId(DownloadedMediaRecord object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _downloadedMediaRecordGetLinks(
  DownloadedMediaRecord object,
) {
  return [];
}

void _downloadedMediaRecordAttach(
  IsarCollection<dynamic> col,
  Id id,
  DownloadedMediaRecord object,
) {
  object.id = id;
}

extension DownloadedMediaRecordByIndex
    on IsarCollection<DownloadedMediaRecord> {
  Future<DownloadedMediaRecord?> getByMediaKey(String mediaKey) {
    return getByIndex(r'mediaKey', [mediaKey]);
  }

  DownloadedMediaRecord? getByMediaKeySync(String mediaKey) {
    return getByIndexSync(r'mediaKey', [mediaKey]);
  }

  Future<bool> deleteByMediaKey(String mediaKey) {
    return deleteByIndex(r'mediaKey', [mediaKey]);
  }

  bool deleteByMediaKeySync(String mediaKey) {
    return deleteByIndexSync(r'mediaKey', [mediaKey]);
  }

  Future<List<DownloadedMediaRecord?>> getAllByMediaKey(
    List<String> mediaKeyValues,
  ) {
    final values = mediaKeyValues.map((e) => [e]).toList();
    return getAllByIndex(r'mediaKey', values);
  }

  List<DownloadedMediaRecord?> getAllByMediaKeySync(
    List<String> mediaKeyValues,
  ) {
    final values = mediaKeyValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'mediaKey', values);
  }

  Future<int> deleteAllByMediaKey(List<String> mediaKeyValues) {
    final values = mediaKeyValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'mediaKey', values);
  }

  int deleteAllByMediaKeySync(List<String> mediaKeyValues) {
    final values = mediaKeyValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'mediaKey', values);
  }

  Future<Id> putByMediaKey(DownloadedMediaRecord object) {
    return putByIndex(r'mediaKey', object);
  }

  Id putByMediaKeySync(DownloadedMediaRecord object, {bool saveLinks = true}) {
    return putByIndexSync(r'mediaKey', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByMediaKey(List<DownloadedMediaRecord> objects) {
    return putAllByIndex(r'mediaKey', objects);
  }

  List<Id> putAllByMediaKeySync(
    List<DownloadedMediaRecord> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'mediaKey', objects, saveLinks: saveLinks);
  }
}

extension DownloadedMediaRecordQueryWhereSort
    on QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QWhere> {
  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhere>
  anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhere>
  anyRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'remoteId'),
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhere>
  anyCourseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'courseId'),
      );
    });
  }
}

extension DownloadedMediaRecordQueryWhere
    on
        QueryBuilder<
          DownloadedMediaRecord,
          DownloadedMediaRecord,
          QWhereClause
        > {
  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  mediaKeyEqualTo(String mediaKey) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'mediaKey', value: [mediaKey]),
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  mediaKeyNotEqualTo(String mediaKey) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'mediaKey',
                lower: [],
                upper: [mediaKey],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'mediaKey',
                lower: [mediaKey],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'mediaKey',
                lower: [mediaKey],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'mediaKey',
                lower: [],
                upper: [mediaKey],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  remoteIdEqualTo(int remoteId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'remoteId', value: [remoteId]),
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  remoteIdNotEqualTo(int remoteId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'remoteId',
                lower: [],
                upper: [remoteId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'remoteId',
                lower: [remoteId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'remoteId',
                lower: [remoteId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'remoteId',
                lower: [],
                upper: [remoteId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  remoteIdGreaterThan(int remoteId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'remoteId',
          lower: [remoteId],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  remoteIdLessThan(int remoteId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'remoteId',
          lower: [],
          upper: [remoteId],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  remoteIdBetween(
    int lowerRemoteId,
    int upperRemoteId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'remoteId',
          lower: [lowerRemoteId],
          includeLower: includeLower,
          upper: [upperRemoteId],
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  courseIdEqualTo(int courseId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'courseId', value: [courseId]),
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  courseIdNotEqualTo(int courseId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'courseId',
                lower: [],
                upper: [courseId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'courseId',
                lower: [courseId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'courseId',
                lower: [courseId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'courseId',
                lower: [],
                upper: [courseId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  courseIdGreaterThan(int courseId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'courseId',
          lower: [courseId],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  courseIdLessThan(int courseId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'courseId',
          lower: [],
          upper: [courseId],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterWhereClause>
  courseIdBetween(
    int lowerCourseId,
    int upperCourseId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'courseId',
          lower: [lowerCourseId],
          includeLower: includeLower,
          upper: [upperCourseId],
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension DownloadedMediaRecordQueryFilter
    on
        QueryBuilder<
          DownloadedMediaRecord,
          DownloadedMediaRecord,
          QFilterCondition
        > {
  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  baseDirectoryIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'baseDirectory'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  baseDirectoryIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'baseDirectory'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  baseDirectoryEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'baseDirectory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  baseDirectoryGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'baseDirectory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  baseDirectoryLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'baseDirectory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  baseDirectoryBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'baseDirectory',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  baseDirectoryStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'baseDirectory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  baseDirectoryEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'baseDirectory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  baseDirectoryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'baseDirectory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  baseDirectoryMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'baseDirectory',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  baseDirectoryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'baseDirectory', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  baseDirectoryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'baseDirectory', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  checksumIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'checksum'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  checksumIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'checksum'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  checksumEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'checksum',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  checksumGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'checksum',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  checksumLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'checksum',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  checksumBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'checksum',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  checksumStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'checksum',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  checksumEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'checksum',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  checksumContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'checksum',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  checksumMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'checksum',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  checksumIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'checksum', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  checksumIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'checksum', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  completedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'completedAt'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  completedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'completedAt'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  completedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'completedAt', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  completedAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'completedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  completedAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'completedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  completedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'completedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  completionAckPendingEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'completionAckPending',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'courseId', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseIdGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'courseId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseIdLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'courseId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'courseId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseTitleIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'courseTitle'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseTitleIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'courseTitle'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseTitleEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'courseTitle',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseTitleGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'courseTitle',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseTitleLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'courseTitle',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseTitleBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'courseTitle',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseTitleStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'courseTitle',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseTitleEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'courseTitle',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseTitleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'courseTitle',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseTitleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'courseTitle',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseTitleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'courseTitle', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  courseTitleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'courseTitle', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  directoryIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'directory'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  directoryIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'directory'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  directoryEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'directory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  directoryGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'directory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  directoryLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'directory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  directoryBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'directory',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  directoryStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'directory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  directoryEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'directory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  directoryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'directory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  directoryMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'directory',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  directoryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'directory', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  directoryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'directory', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  downloadedBytesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'downloadedBytes', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  downloadedBytesGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'downloadedBytes',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  downloadedBytesLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'downloadedBytes',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  downloadedBytesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'downloadedBytes',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  durationSecondsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'durationSeconds', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  durationSecondsGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'durationSeconds',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  durationSecondsLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'durationSeconds',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  durationSecondsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'durationSeconds',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSha256IsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'encryptedSha256'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSha256IsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'encryptedSha256'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSha256EqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'encryptedSha256',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSha256GreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'encryptedSha256',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSha256LessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'encryptedSha256',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSha256Between(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'encryptedSha256',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSha256StartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'encryptedSha256',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSha256EndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'encryptedSha256',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSha256Contains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'encryptedSha256',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSha256Matches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'encryptedSha256',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSha256IsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'encryptedSha256', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSha256IsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'encryptedSha256', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSizeBytesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'encryptedSizeBytes', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSizeBytesGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'encryptedSizeBytes',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSizeBytesLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'encryptedSizeBytes',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptedSizeBytesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'encryptedSizeBytes',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptionAlgorithmIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'encryptionAlgorithm'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptionAlgorithmIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'encryptionAlgorithm'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptionAlgorithmEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'encryptionAlgorithm',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptionAlgorithmGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'encryptionAlgorithm',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptionAlgorithmLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'encryptionAlgorithm',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptionAlgorithmBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'encryptionAlgorithm',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptionAlgorithmStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'encryptionAlgorithm',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptionAlgorithmEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'encryptionAlgorithm',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptionAlgorithmContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'encryptionAlgorithm',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptionAlgorithmMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'encryptionAlgorithm',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptionAlgorithmIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'encryptionAlgorithm', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  encryptionAlgorithmIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          property: r'encryptionAlgorithm',
          value: '',
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  errorMessageIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'errorMessage'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  errorMessageIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'errorMessage'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  errorMessageEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'errorMessage',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  errorMessageGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'errorMessage',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  errorMessageLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'errorMessage',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  errorMessageBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'errorMessage',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  errorMessageStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'errorMessage',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  errorMessageEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'errorMessage',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  errorMessageContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'errorMessage',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  errorMessageMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'errorMessage',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  errorMessageIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'errorMessage', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  errorMessageIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'errorMessage', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  extensionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'extension'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  extensionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'extension'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  extensionEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'extension',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  extensionGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'extension',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  extensionLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'extension',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  extensionBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'extension',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  extensionStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'extension',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  extensionEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'extension',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  extensionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'extension',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  extensionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'extension',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  extensionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'extension', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  extensionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'extension', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  filenameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'filename'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  filenameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'filename'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  filenameEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'filename',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  filenameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'filename',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  filenameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'filename',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  filenameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'filename',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  filenameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'filename',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  filenameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'filename',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  filenameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'filename',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  filenameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'filename',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  filenameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'filename', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  filenameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'filename', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  hmacBase64IsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'hmacBase64'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  hmacBase64IsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'hmacBase64'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  hmacBase64EqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'hmacBase64',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  hmacBase64GreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'hmacBase64',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  hmacBase64LessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'hmacBase64',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  hmacBase64Between(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'hmacBase64',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  hmacBase64StartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'hmacBase64',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  hmacBase64EndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'hmacBase64',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  hmacBase64Contains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'hmacBase64',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  hmacBase64Matches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'hmacBase64',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  hmacBase64IsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'hmacBase64', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  hmacBase64IsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'hmacBase64', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lastPositionSecondsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lastPositionSeconds', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lastPositionSecondsGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lastPositionSeconds',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lastPositionSecondsLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lastPositionSeconds',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lastPositionSecondsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lastPositionSeconds',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lessonLabelIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'lessonLabel'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lessonLabelIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'lessonLabel'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lessonLabelEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'lessonLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lessonLabelGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lessonLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lessonLabelLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lessonLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lessonLabelBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lessonLabel',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lessonLabelStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'lessonLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lessonLabelEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'lessonLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lessonLabelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'lessonLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lessonLabelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'lessonLabel',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lessonLabelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lessonLabel', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  lessonLabelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'lessonLabel', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  licenseRevokedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'licenseRevoked', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mediaKeyEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'mediaKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mediaKeyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'mediaKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mediaKeyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'mediaKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mediaKeyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'mediaKey',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mediaKeyStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'mediaKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mediaKeyEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'mediaKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mediaKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'mediaKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mediaKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'mediaKey',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mediaKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'mediaKey', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mediaKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'mediaKey', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mimeTypeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'mimeType'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mimeTypeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'mimeType'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mimeTypeEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'mimeType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mimeTypeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'mimeType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mimeTypeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'mimeType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mimeTypeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'mimeType',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mimeTypeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'mimeType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mimeTypeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'mimeType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mimeTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'mimeType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mimeTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'mimeType',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mimeTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'mimeType', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  mimeTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'mimeType', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  nonceBase64IsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'nonceBase64'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  nonceBase64IsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'nonceBase64'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  nonceBase64EqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'nonceBase64',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  nonceBase64GreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'nonceBase64',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  nonceBase64LessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'nonceBase64',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  nonceBase64Between(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'nonceBase64',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  nonceBase64StartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'nonceBase64',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  nonceBase64EndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'nonceBase64',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  nonceBase64Contains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'nonceBase64',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  nonceBase64Matches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'nonceBase64',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  nonceBase64IsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'nonceBase64', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  nonceBase64IsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'nonceBase64', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  offlineExpiresAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'offlineExpiresAt'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  offlineExpiresAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'offlineExpiresAt'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  offlineExpiresAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'offlineExpiresAt', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  offlineExpiresAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'offlineExpiresAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  offlineExpiresAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'offlineExpiresAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  offlineExpiresAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'offlineExpiresAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  originalNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'originalName'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  originalNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'originalName'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  originalNameEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'originalName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  originalNameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'originalName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  originalNameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'originalName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  originalNameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'originalName',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  originalNameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'originalName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  originalNameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'originalName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  originalNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'originalName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  originalNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'originalName',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  originalNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'originalName', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  originalNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'originalName', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordCipherTextIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'passwordCipherText'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordCipherTextIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'passwordCipherText'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordCipherTextEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'passwordCipherText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordCipherTextGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'passwordCipherText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordCipherTextLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'passwordCipherText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordCipherTextBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'passwordCipherText',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordCipherTextStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'passwordCipherText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordCipherTextEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'passwordCipherText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordCipherTextContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'passwordCipherText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordCipherTextMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'passwordCipherText',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordCipherTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'passwordCipherText', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordCipherTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'passwordCipherText', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordMacIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'passwordMac'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordMacIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'passwordMac'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordMacEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'passwordMac',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordMacGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'passwordMac',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordMacLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'passwordMac',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordMacBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'passwordMac',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordMacStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'passwordMac',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordMacEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'passwordMac',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordMacContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'passwordMac',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordMacMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'passwordMac',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordMacIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'passwordMac', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordMacIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'passwordMac', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordNonceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'passwordNonce'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordNonceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'passwordNonce'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordNonceEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'passwordNonce',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordNonceGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'passwordNonce',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordNonceLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'passwordNonce',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordNonceBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'passwordNonce',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordNonceStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'passwordNonce',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordNonceEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'passwordNonce',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordNonceContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'passwordNonce',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordNonceMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'passwordNonce',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordNonceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'passwordNonce', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordNonceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'passwordNonce', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordVersionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'passwordVersion', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordVersionGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'passwordVersion',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordVersionLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'passwordVersion',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  passwordVersionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'passwordVersion',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  qualityIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'quality'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  qualityIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'quality'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  qualityEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'quality',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  qualityGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'quality',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  qualityLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'quality',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  qualityBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'quality',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  qualityStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'quality',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  qualityEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'quality',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  qualityContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'quality',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  qualityMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'quality',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  qualityIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'quality', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  qualityIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'quality', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  refreshAfterIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'refreshAfter'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  refreshAfterIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'refreshAfter'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  refreshAfterEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'refreshAfter', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  refreshAfterGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'refreshAfter',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  refreshAfterLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'refreshAfter',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  refreshAfterBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'refreshAfter',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  refreshAttemptsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'refreshAttempts', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  refreshAttemptsGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'refreshAttempts',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  refreshAttemptsLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'refreshAttempts',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  refreshAttemptsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'refreshAttempts',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  remoteIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'remoteId', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  remoteIdGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'remoteId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  remoteIdLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'remoteId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  remoteIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'remoteId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  serverDownloadIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'serverDownloadId'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  serverDownloadIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'serverDownloadId'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  serverDownloadIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'serverDownloadId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  serverDownloadIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'serverDownloadId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  serverDownloadIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'serverDownloadId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  serverDownloadIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'serverDownloadId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  serverDownloadIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'serverDownloadId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  serverDownloadIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'serverDownloadId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  serverDownloadIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'serverDownloadId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  serverDownloadIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'serverDownloadId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  serverDownloadIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'serverDownloadId', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  serverDownloadIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'serverDownloadId', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  signatureIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'signature'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  signatureIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'signature'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  signatureEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'signature',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  signatureGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'signature',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  signatureLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'signature',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  signatureBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'signature',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  signatureStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'signature',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  signatureEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'signature',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  signatureContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'signature',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  signatureMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'signature',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  signatureIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'signature', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  signatureIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'signature', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sizeBytesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'sizeBytes', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sizeBytesGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'sizeBytes',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sizeBytesLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'sizeBytes',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sizeBytesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'sizeBytes',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sourceSha256IsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'sourceSha256'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sourceSha256IsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'sourceSha256'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sourceSha256EqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'sourceSha256',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sourceSha256GreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'sourceSha256',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sourceSha256LessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'sourceSha256',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sourceSha256Between(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'sourceSha256',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sourceSha256StartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'sourceSha256',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sourceSha256EndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'sourceSha256',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sourceSha256Contains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'sourceSha256',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sourceSha256Matches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'sourceSha256',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sourceSha256IsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'sourceSha256', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  sourceSha256IsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'sourceSha256', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  statusEqualTo(DownloadStatus value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'status', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  statusGreaterThan(DownloadStatus value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'status',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  statusLessThan(DownloadStatus value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'status',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  statusBetween(
    DownloadStatus lower,
    DownloadStatus upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'status',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  storageIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'storage'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  storageIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'storage'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  storageEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'storage',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  storageGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'storage',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  storageLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'storage',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  storageBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'storage',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  storageStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'storage',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  storageEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'storage',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  storageContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'storage',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  storageMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'storage',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  storageIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'storage', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  storageIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'storage', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  taskIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'taskId'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  taskIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'taskId'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  taskIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'taskId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  taskIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'taskId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  taskIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'taskId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  taskIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'taskId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  taskIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'taskId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  taskIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'taskId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  taskIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'taskId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  taskIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'taskId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  taskIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'taskId', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  taskIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'taskId', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  titleIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'title'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  titleIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'title'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  titleEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  titleGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  titleLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  titleBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'title',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  titleStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  titleEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  titleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  titleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'title',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'title', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'title', value: ''),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  typeEqualTo(DownloadedMediaType value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'type', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  typeGreaterThan(DownloadedMediaType value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'type',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  typeLessThan(DownloadedMediaType value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'type',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  typeBetween(
    DownloadedMediaType lower,
    DownloadedMediaType upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'type',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  updatedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  updatedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  urlExpiresAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'urlExpiresAt'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  urlExpiresAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'urlExpiresAt'),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  urlExpiresAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'urlExpiresAt', value: value),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  urlExpiresAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'urlExpiresAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  urlExpiresAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'urlExpiresAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DownloadedMediaRecord,
    DownloadedMediaRecord,
    QAfterFilterCondition
  >
  urlExpiresAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'urlExpiresAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension DownloadedMediaRecordQueryObject
    on
        QueryBuilder<
          DownloadedMediaRecord,
          DownloadedMediaRecord,
          QFilterCondition
        > {}

extension DownloadedMediaRecordQueryLinks
    on
        QueryBuilder<
          DownloadedMediaRecord,
          DownloadedMediaRecord,
          QFilterCondition
        > {}

extension DownloadedMediaRecordQuerySortBy
    on QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QSortBy> {
  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByBaseDirectory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'baseDirectory', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByBaseDirectoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'baseDirectory', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByChecksum() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'checksum', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByChecksumDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'checksum', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByCompletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByCompletionAckPending() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionAckPending', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByCompletionAckPendingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionAckPending', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByCourseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'courseId', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByCourseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'courseId', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByCourseTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'courseTitle', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByCourseTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'courseTitle', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByDirectory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'directory', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByDirectoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'directory', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByDownloadedBytes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadedBytes', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByDownloadedBytesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadedBytes', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByDurationSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationSeconds', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByDurationSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationSeconds', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByEncryptedSha256() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'encryptedSha256', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByEncryptedSha256Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'encryptedSha256', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByEncryptedSizeBytes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'encryptedSizeBytes', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByEncryptedSizeBytesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'encryptedSizeBytes', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByEncryptionAlgorithm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'encryptionAlgorithm', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByEncryptionAlgorithmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'encryptionAlgorithm', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByErrorMessage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'errorMessage', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByErrorMessageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'errorMessage', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByExtension() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'extension', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByExtensionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'extension', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByFilename() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'filename', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByFilenameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'filename', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByHmacBase64() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hmacBase64', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByHmacBase64Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hmacBase64', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByLastPositionSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastPositionSeconds', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByLastPositionSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastPositionSeconds', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByLessonLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lessonLabel', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByLessonLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lessonLabel', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByLicenseRevoked() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'licenseRevoked', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByLicenseRevokedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'licenseRevoked', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByMediaKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mediaKey', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByMediaKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mediaKey', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByMimeType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mimeType', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByMimeTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mimeType', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByNonceBase64() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nonceBase64', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByNonceBase64Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nonceBase64', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByOfflineExpiresAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'offlineExpiresAt', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByOfflineExpiresAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'offlineExpiresAt', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByOriginalName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalName', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByOriginalNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalName', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByPasswordCipherText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordCipherText', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByPasswordCipherTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordCipherText', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByPasswordMac() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordMac', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByPasswordMacDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordMac', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByPasswordNonce() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordNonce', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByPasswordNonceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordNonce', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByPasswordVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordVersion', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByPasswordVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordVersion', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByQuality() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quality', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByQualityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quality', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByRefreshAfter() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refreshAfter', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByRefreshAfterDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refreshAfter', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByRefreshAttempts() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refreshAttempts', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByRefreshAttemptsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refreshAttempts', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByServerDownloadId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverDownloadId', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByServerDownloadIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverDownloadId', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortBySignature() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'signature', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortBySignatureDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'signature', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortBySizeBytes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sizeBytes', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortBySizeBytesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sizeBytes', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortBySourceSha256() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceSha256', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortBySourceSha256Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceSha256', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByStorage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'storage', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByStorageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'storage', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByTaskId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taskId', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByTaskIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taskId', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByUrlExpiresAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urlExpiresAt', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  sortByUrlExpiresAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urlExpiresAt', Sort.desc);
    });
  }
}

extension DownloadedMediaRecordQuerySortThenBy
    on QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QSortThenBy> {
  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByBaseDirectory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'baseDirectory', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByBaseDirectoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'baseDirectory', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByChecksum() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'checksum', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByChecksumDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'checksum', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByCompletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByCompletionAckPending() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionAckPending', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByCompletionAckPendingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionAckPending', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByCourseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'courseId', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByCourseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'courseId', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByCourseTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'courseTitle', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByCourseTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'courseTitle', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByDirectory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'directory', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByDirectoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'directory', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByDownloadedBytes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadedBytes', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByDownloadedBytesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadedBytes', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByDurationSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationSeconds', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByDurationSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationSeconds', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByEncryptedSha256() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'encryptedSha256', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByEncryptedSha256Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'encryptedSha256', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByEncryptedSizeBytes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'encryptedSizeBytes', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByEncryptedSizeBytesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'encryptedSizeBytes', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByEncryptionAlgorithm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'encryptionAlgorithm', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByEncryptionAlgorithmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'encryptionAlgorithm', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByErrorMessage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'errorMessage', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByErrorMessageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'errorMessage', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByExtension() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'extension', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByExtensionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'extension', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByFilename() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'filename', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByFilenameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'filename', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByHmacBase64() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hmacBase64', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByHmacBase64Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hmacBase64', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByLastPositionSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastPositionSeconds', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByLastPositionSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastPositionSeconds', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByLessonLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lessonLabel', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByLessonLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lessonLabel', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByLicenseRevoked() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'licenseRevoked', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByLicenseRevokedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'licenseRevoked', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByMediaKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mediaKey', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByMediaKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mediaKey', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByMimeType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mimeType', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByMimeTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mimeType', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByNonceBase64() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nonceBase64', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByNonceBase64Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nonceBase64', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByOfflineExpiresAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'offlineExpiresAt', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByOfflineExpiresAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'offlineExpiresAt', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByOriginalName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalName', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByOriginalNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalName', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByPasswordCipherText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordCipherText', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByPasswordCipherTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordCipherText', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByPasswordMac() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordMac', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByPasswordMacDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordMac', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByPasswordNonce() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordNonce', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByPasswordNonceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordNonce', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByPasswordVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordVersion', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByPasswordVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passwordVersion', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByQuality() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quality', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByQualityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quality', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByRefreshAfter() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refreshAfter', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByRefreshAfterDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refreshAfter', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByRefreshAttempts() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refreshAttempts', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByRefreshAttemptsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refreshAttempts', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByServerDownloadId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverDownloadId', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByServerDownloadIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverDownloadId', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenBySignature() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'signature', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenBySignatureDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'signature', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenBySizeBytes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sizeBytes', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenBySizeBytesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sizeBytes', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenBySourceSha256() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceSha256', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenBySourceSha256Desc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceSha256', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByStorage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'storage', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByStorageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'storage', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByTaskId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taskId', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByTaskIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taskId', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByUrlExpiresAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urlExpiresAt', Sort.asc);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QAfterSortBy>
  thenByUrlExpiresAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urlExpiresAt', Sort.desc);
    });
  }
}

extension DownloadedMediaRecordQueryWhereDistinct
    on QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct> {
  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByBaseDirectory({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'baseDirectory',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByChecksum({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'checksum', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'completedAt');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByCompletionAckPending() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'completionAckPending');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByCourseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'courseId');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByCourseTitle({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'courseTitle', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByDirectory({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'directory', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByDownloadedBytes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'downloadedBytes');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByDurationSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'durationSeconds');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByEncryptedSha256({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'encryptedSha256',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByEncryptedSizeBytes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'encryptedSizeBytes');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByEncryptionAlgorithm({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'encryptionAlgorithm',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByErrorMessage({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'errorMessage', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByExtension({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'extension', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByFilename({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'filename', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByHmacBase64({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hmacBase64', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByLastPositionSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastPositionSeconds');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByLessonLabel({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lessonLabel', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByLicenseRevoked() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'licenseRevoked');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByMediaKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mediaKey', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByMimeType({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mimeType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByNonceBase64({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nonceBase64', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByOfflineExpiresAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'offlineExpiresAt');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByOriginalName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'originalName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByPasswordCipherText({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'passwordCipherText',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByPasswordMac({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'passwordMac', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByPasswordNonce({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'passwordNonce',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByPasswordVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'passwordVersion');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByQuality({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'quality', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByRefreshAfter() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'refreshAfter');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByRefreshAttempts() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'refreshAttempts');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remoteId');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByServerDownloadId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'serverDownloadId',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctBySignature({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'signature', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctBySizeBytes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sizeBytes');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctBySourceSha256({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sourceSha256', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByStorage({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'storage', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByTaskId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'taskId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByTitle({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'type');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaRecord, QDistinct>
  distinctByUrlExpiresAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'urlExpiresAt');
    });
  }
}

extension DownloadedMediaRecordQueryProperty
    on
        QueryBuilder<
          DownloadedMediaRecord,
          DownloadedMediaRecord,
          QQueryProperty
        > {
  QueryBuilder<DownloadedMediaRecord, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  baseDirectoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'baseDirectory');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  checksumProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'checksum');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DateTime?, QQueryOperations>
  completedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'completedAt');
    });
  }

  QueryBuilder<DownloadedMediaRecord, bool, QQueryOperations>
  completionAckPendingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'completionAckPending');
    });
  }

  QueryBuilder<DownloadedMediaRecord, int, QQueryOperations>
  courseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'courseId');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  courseTitleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'courseTitle');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DateTime, QQueryOperations>
  createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  directoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'directory');
    });
  }

  QueryBuilder<DownloadedMediaRecord, int, QQueryOperations>
  downloadedBytesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'downloadedBytes');
    });
  }

  QueryBuilder<DownloadedMediaRecord, int, QQueryOperations>
  durationSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'durationSeconds');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  encryptedSha256Property() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'encryptedSha256');
    });
  }

  QueryBuilder<DownloadedMediaRecord, int, QQueryOperations>
  encryptedSizeBytesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'encryptedSizeBytes');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  encryptionAlgorithmProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'encryptionAlgorithm');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  errorMessageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'errorMessage');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  extensionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'extension');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  filenameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'filename');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  hmacBase64Property() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hmacBase64');
    });
  }

  QueryBuilder<DownloadedMediaRecord, int, QQueryOperations>
  lastPositionSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastPositionSeconds');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  lessonLabelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lessonLabel');
    });
  }

  QueryBuilder<DownloadedMediaRecord, bool, QQueryOperations>
  licenseRevokedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'licenseRevoked');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String, QQueryOperations>
  mediaKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mediaKey');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  mimeTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mimeType');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  nonceBase64Property() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nonceBase64');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DateTime?, QQueryOperations>
  offlineExpiresAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'offlineExpiresAt');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  originalNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'originalName');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  passwordCipherTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'passwordCipherText');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  passwordMacProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'passwordMac');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  passwordNonceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'passwordNonce');
    });
  }

  QueryBuilder<DownloadedMediaRecord, int, QQueryOperations>
  passwordVersionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'passwordVersion');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  qualityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'quality');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DateTime?, QQueryOperations>
  refreshAfterProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'refreshAfter');
    });
  }

  QueryBuilder<DownloadedMediaRecord, int, QQueryOperations>
  refreshAttemptsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'refreshAttempts');
    });
  }

  QueryBuilder<DownloadedMediaRecord, int, QQueryOperations>
  remoteIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remoteId');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  serverDownloadIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'serverDownloadId');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  signatureProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'signature');
    });
  }

  QueryBuilder<DownloadedMediaRecord, int, QQueryOperations>
  sizeBytesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sizeBytes');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  sourceSha256Property() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sourceSha256');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadStatus, QQueryOperations>
  statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  storageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'storage');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  taskIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'taskId');
    });
  }

  QueryBuilder<DownloadedMediaRecord, String?, QQueryOperations>
  titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DownloadedMediaType, QQueryOperations>
  typeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'type');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<DownloadedMediaRecord, DateTime?, QQueryOperations>
  urlExpiresAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'urlExpiresAt');
    });
  }
}
