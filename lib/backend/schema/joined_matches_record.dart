import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class JoinedMatchesRecord extends FirestoreRecord {
  JoinedMatchesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "matchId" field.
  DocumentReference? _matchId;
  DocumentReference? get matchId => _matchId;
  bool hasMatchId() => _matchId != null;

  // "position" field.
  String? _position;
  String get position => _position ?? '';
  bool hasPosition() => _position != null;

  // "notes" field.
  String? _notes;
  String get notes => _notes ?? '';
  bool hasNotes() => _notes != null;

  // "substitutionAvalibility" field.
  bool? _substitutionAvalibility;
  bool get substitutionAvalibility => _substitutionAvalibility ?? false;
  bool hasSubstitutionAvalibility() => _substitutionAvalibility != null;

  // "userID" field.
  String? _userID;
  String get userID => _userID ?? '';
  bool hasUserID() => _userID != null;

  // "matchName" field.
  String? _matchName;
  String get matchName => _matchName ?? '';
  bool hasMatchName() => _matchName != null;

  void _initializeFields() {
    _matchId = snapshotData['matchId'] as DocumentReference?;
    _position = snapshotData['position'] as String?;
    _notes = snapshotData['notes'] as String?;
    _substitutionAvalibility = snapshotData['substitutionAvalibility'] as bool?;
    _userID = snapshotData['userID'] as String?;
    _matchName = snapshotData['matchName'] as String?;
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: 'kickmatch2')
      .collection('joinedMatches');

  static Stream<JoinedMatchesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => JoinedMatchesRecord.fromSnapshot(s));

  static Future<JoinedMatchesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => JoinedMatchesRecord.fromSnapshot(s));

  static JoinedMatchesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      JoinedMatchesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static JoinedMatchesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      JoinedMatchesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'JoinedMatchesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is JoinedMatchesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createJoinedMatchesRecordData({
  DocumentReference? matchId,
  String? position,
  String? notes,
  bool? substitutionAvalibility,
  String? userID,
  String? matchName,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'matchId': matchId,
      'position': position,
      'notes': notes,
      'substitutionAvalibility': substitutionAvalibility,
      'userID': userID,
      'matchName': matchName,
    }.withoutNulls,
  );

  return firestoreData;
}

class JoinedMatchesRecordDocumentEquality
    implements Equality<JoinedMatchesRecord> {
  const JoinedMatchesRecordDocumentEquality();

  @override
  bool equals(JoinedMatchesRecord? e1, JoinedMatchesRecord? e2) {
    return e1?.matchId == e2?.matchId &&
        e1?.position == e2?.position &&
        e1?.notes == e2?.notes &&
        e1?.substitutionAvalibility == e2?.substitutionAvalibility &&
        e1?.userID == e2?.userID &&
        e1?.matchName == e2?.matchName;
  }

  @override
  int hash(JoinedMatchesRecord? e) => const ListEquality().hash([
        e?.matchId,
        e?.position,
        e?.notes,
        e?.substitutionAvalibility,
        e?.userID,
        e?.matchName
      ]);

  @override
  bool isValidKey(Object? o) => o is JoinedMatchesRecord;
}
