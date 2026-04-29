import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FieldsRecord extends FirestoreRecord {
  FieldsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "feildSide" field.
  int? _feildSide;
  int get feildSide => _feildSide ?? 0;
  bool hasFeildSide() => _feildSide != null;

  // "fieldCity" field.
  String? _fieldCity;
  String get fieldCity => _fieldCity ?? '';
  bool hasFieldCity() => _fieldCity != null;

  // "fieldName" field.
  String? _fieldName;
  String get fieldName => _fieldName ?? '';
  bool hasFieldName() => _fieldName != null;

  // "fieldPrice" field.
  int? _fieldPrice;
  int get fieldPrice => _fieldPrice ?? 0;
  bool hasFieldPrice() => _fieldPrice != null;

  // "locationLink" field.
  String? _locationLink;
  String get locationLink => _locationLink ?? '';
  bool hasLocationLink() => _locationLink != null;

  // "fieldrating" field.
  double? _fieldrating;
  double get fieldrating => _fieldrating ?? 0.0;
  bool hasFieldrating() => _fieldrating != null;

  // "ID" field.
  String? _id;
  String get id => _id ?? '';
  bool hasId() => _id != null;

  void _initializeFields() {
    _feildSide = castToType<int>(snapshotData['feildSide']);
    _fieldCity = snapshotData['fieldCity'] as String?;
    _fieldName = snapshotData['fieldName'] as String?;
    _fieldPrice = castToType<int>(snapshotData['fieldPrice']);
    _locationLink = snapshotData['locationLink'] as String?;
    _fieldrating = castToType<double>(snapshotData['fieldrating']);
    _id = snapshotData['ID'] as String?;
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: 'kickmatch2')
      .collection('fields');

  static Stream<FieldsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FieldsRecord.fromSnapshot(s));

  static Future<FieldsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FieldsRecord.fromSnapshot(s));

  static FieldsRecord fromSnapshot(DocumentSnapshot snapshot) => FieldsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FieldsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FieldsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FieldsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FieldsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFieldsRecordData({
  int? feildSide,
  String? fieldCity,
  String? fieldName,
  int? fieldPrice,
  String? locationLink,
  double? fieldrating,
  String? id,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'feildSide': feildSide,
      'fieldCity': fieldCity,
      'fieldName': fieldName,
      'fieldPrice': fieldPrice,
      'locationLink': locationLink,
      'fieldrating': fieldrating,
      'ID': id,
    }.withoutNulls,
  );

  return firestoreData;
}

class FieldsRecordDocumentEquality implements Equality<FieldsRecord> {
  const FieldsRecordDocumentEquality();

  @override
  bool equals(FieldsRecord? e1, FieldsRecord? e2) {
    return e1?.feildSide == e2?.feildSide &&
        e1?.fieldCity == e2?.fieldCity &&
        e1?.fieldName == e2?.fieldName &&
        e1?.fieldPrice == e2?.fieldPrice &&
        e1?.locationLink == e2?.locationLink &&
        e1?.fieldrating == e2?.fieldrating &&
        e1?.id == e2?.id;
  }

  @override
  int hash(FieldsRecord? e) => const ListEquality().hash([
        e?.feildSide,
        e?.fieldCity,
        e?.fieldName,
        e?.fieldPrice,
        e?.locationLink,
        e?.fieldrating,
        e?.id
      ]);

  @override
  bool isValidKey(Object? o) => o is FieldsRecord;
}
