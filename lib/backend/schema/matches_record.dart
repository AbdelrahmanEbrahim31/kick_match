import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MatchesRecord extends FirestoreRecord {
  MatchesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Date" field.
  String? _date;
  String get date => _date ?? '';
  bool hasDate() => _date != null;

  // "Time" field.
  String? _time;
  String get time => _time ?? '';
  bool hasTime() => _time != null;

  // "AwayTeam" field.
  String? _awayTeam;
  String get awayTeam => _awayTeam ?? '';
  bool hasAwayTeam() => _awayTeam != null;

  // "Duration" field.
  String? _duration;
  String get duration => _duration ?? '';
  bool hasDuration() => _duration != null;

  // "HomeTeam" field.
  String? _homeTeam;
  String get homeTeam => _homeTeam ?? '';
  bool hasHomeTeam() => _homeTeam != null;

  // "fieldID" field.
  String? _fieldID;
  String get fieldID => _fieldID ?? '';
  bool hasFieldID() => _fieldID != null;

  // "PlayersNum" field.
  int? _playersNum;
  int get playersNum => _playersNum ?? 0;
  bool hasPlayersNum() => _playersNum != null;

  void _initializeFields() {
    _date = snapshotData['Date'] as String?;
    _time = snapshotData['Time'] as String?;
    _awayTeam = snapshotData['AwayTeam'] as String?;
    _duration = snapshotData['Duration'] as String?;
    _homeTeam = snapshotData['HomeTeam'] as String?;
    _fieldID = snapshotData['fieldID'] as String?;
    _playersNum = castToType<int>(snapshotData['PlayersNum']);
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: 'kickmatch2')
      .collection('Matches');

  static Stream<MatchesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MatchesRecord.fromSnapshot(s));

  static Future<MatchesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MatchesRecord.fromSnapshot(s));

  static MatchesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MatchesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MatchesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MatchesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MatchesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MatchesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMatchesRecordData({
  String? date,
  String? time,
  String? awayTeam,
  String? duration,
  String? homeTeam,
  String? fieldID,
  int? playersNum,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Date': date,
      'Time': time,
      'AwayTeam': awayTeam,
      'Duration': duration,
      'HomeTeam': homeTeam,
      'fieldID': fieldID,
      'PlayersNum': playersNum,
    }.withoutNulls,
  );

  return firestoreData;
}

class MatchesRecordDocumentEquality implements Equality<MatchesRecord> {
  const MatchesRecordDocumentEquality();

  @override
  bool equals(MatchesRecord? e1, MatchesRecord? e2) {
    return e1?.date == e2?.date &&
        e1?.time == e2?.time &&
        e1?.awayTeam == e2?.awayTeam &&
        e1?.duration == e2?.duration &&
        e1?.homeTeam == e2?.homeTeam &&
        e1?.fieldID == e2?.fieldID &&
        e1?.playersNum == e2?.playersNum;
  }

  @override
  int hash(MatchesRecord? e) => const ListEquality().hash([
        e?.date,
        e?.time,
        e?.awayTeam,
        e?.duration,
        e?.homeTeam,
        e?.fieldID,
        e?.playersNum
      ]);

  @override
  bool isValidKey(Object? o) => o is MatchesRecord;
}
