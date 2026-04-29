import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TeamPlayersRecord extends FirestoreRecord {
  TeamPlayersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "playerName" field.
  String? _playerName;
  String get playerName => _playerName ?? '';
  bool hasPlayerName() => _playerName != null;

  // "playerPhone" field.
  String? _playerPhone;
  String get playerPhone => _playerPhone ?? '';
  bool hasPlayerPhone() => _playerPhone != null;

  // "playerPosition" field.
  String? _playerPosition;
  String get playerPosition => _playerPosition ?? '';
  bool hasPlayerPosition() => _playerPosition != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _playerName = snapshotData['playerName'] as String?;
    _playerPhone = snapshotData['playerPhone'] as String?;
    _playerPosition = snapshotData['playerPosition'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('teamPlayers')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(), databaseId: 'kickmatch2')
              .collectionGroup('teamPlayers');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('teamPlayers').doc(id);

  static Stream<TeamPlayersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TeamPlayersRecord.fromSnapshot(s));

  static Future<TeamPlayersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TeamPlayersRecord.fromSnapshot(s));

  static TeamPlayersRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TeamPlayersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TeamPlayersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TeamPlayersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TeamPlayersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TeamPlayersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTeamPlayersRecordData({
  String? playerName,
  String? playerPhone,
  String? playerPosition,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'playerName': playerName,
      'playerPhone': playerPhone,
      'playerPosition': playerPosition,
    }.withoutNulls,
  );

  return firestoreData;
}

class TeamPlayersRecordDocumentEquality implements Equality<TeamPlayersRecord> {
  const TeamPlayersRecordDocumentEquality();

  @override
  bool equals(TeamPlayersRecord? e1, TeamPlayersRecord? e2) {
    return e1?.playerName == e2?.playerName &&
        e1?.playerPhone == e2?.playerPhone &&
        e1?.playerPosition == e2?.playerPosition;
  }

  @override
  int hash(TeamPlayersRecord? e) => const ListEquality()
      .hash([e?.playerName, e?.playerPhone, e?.playerPosition]);

  @override
  bool isValidKey(Object? o) => o is TeamPlayersRecord;
}
