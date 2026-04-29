import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TeamsRecord extends FirestoreRecord {
  TeamsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "teamName" field.
  String? _teamName;
  String get teamName => _teamName ?? '';
  bool hasTeamName() => _teamName != null;

  // "captainName" field.
  String? _captainName;
  String get captainName => _captainName ?? '';
  bool hasCaptainName() => _captainName != null;

  // "teamCategory" field.
  String? _teamCategory;
  String get teamCategory => _teamCategory ?? '';
  bool hasTeamCategory() => _teamCategory != null;

  // "players" field.
  List<DocumentReference>? _players;
  List<DocumentReference> get players => _players ?? const [];
  bool hasPlayers() => _players != null;

  // "availabletyTime" field.
  String? _availabletyTime;
  String get availabletyTime => _availabletyTime ?? '';
  bool hasAvailabletyTime() => _availabletyTime != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _teamName = snapshotData['teamName'] as String?;
    _captainName = snapshotData['captainName'] as String?;
    _teamCategory = snapshotData['teamCategory'] as String?;
    _players = getDataList(snapshotData['players']);
    _availabletyTime = snapshotData['availabletyTime'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('teams')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(), databaseId: 'kickmatch2')
              .collectionGroup('teams');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('teams').doc(id);

  static Stream<TeamsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TeamsRecord.fromSnapshot(s));

  static Future<TeamsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TeamsRecord.fromSnapshot(s));

  static TeamsRecord fromSnapshot(DocumentSnapshot snapshot) => TeamsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TeamsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TeamsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TeamsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TeamsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTeamsRecordData({
  String? teamName,
  String? captainName,
  String? teamCategory,
  String? availabletyTime,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'teamName': teamName,
      'captainName': captainName,
      'teamCategory': teamCategory,
      'availabletyTime': availabletyTime,
    }.withoutNulls,
  );

  return firestoreData;
}

class TeamsRecordDocumentEquality implements Equality<TeamsRecord> {
  const TeamsRecordDocumentEquality();

  @override
  bool equals(TeamsRecord? e1, TeamsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.teamName == e2?.teamName &&
        e1?.captainName == e2?.captainName &&
        e1?.teamCategory == e2?.teamCategory &&
        listEquality.equals(e1?.players, e2?.players) &&
        e1?.availabletyTime == e2?.availabletyTime;
  }

  @override
  int hash(TeamsRecord? e) => const ListEquality().hash([
        e?.teamName,
        e?.captainName,
        e?.teamCategory,
        e?.players,
        e?.availabletyTime
      ]);

  @override
  bool isValidKey(Object? o) => o is TeamsRecord;
}
