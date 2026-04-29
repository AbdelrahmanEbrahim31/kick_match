import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TournamentsListRecord extends FirestoreRecord {
  TournamentsListRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "tournamentName" field.
  String? _tournamentName;
  String get tournamentName => _tournamentName ?? '';
  bool hasTournamentName() => _tournamentName != null;

  // "tournamentLocation" field.
  String? _tournamentLocation;
  String get tournamentLocation => _tournamentLocation ?? '';
  bool hasTournamentLocation() => _tournamentLocation != null;

  // "ID" field.
  String? _id;
  String get id => _id ?? '';
  bool hasId() => _id != null;

  // "tournamentStartDate" field.
  DateTime? _tournamentStartDate;
  DateTime? get tournamentStartDate => _tournamentStartDate;
  bool hasTournamentStartDate() => _tournamentStartDate != null;

  // "tournamentEndDate" field.
  DateTime? _tournamentEndDate;
  DateTime? get tournamentEndDate => _tournamentEndDate;
  bool hasTournamentEndDate() => _tournamentEndDate != null;

  // "numOfTeams" field.
  int? _numOfTeams;
  int get numOfTeams => _numOfTeams ?? 0;
  bool hasNumOfTeams() => _numOfTeams != null;

  // "firstPrize" field.
  String? _firstPrize;
  String get firstPrize => _firstPrize ?? '';
  bool hasFirstPrize() => _firstPrize != null;

  void _initializeFields() {
    _tournamentName = snapshotData['tournamentName'] as String?;
    _tournamentLocation = snapshotData['tournamentLocation'] as String?;
    _id = snapshotData['ID'] as String?;
    _tournamentStartDate = snapshotData['tournamentStartDate'] as DateTime?;
    _tournamentEndDate = snapshotData['tournamentEndDate'] as DateTime?;
    _numOfTeams = castToType<int>(snapshotData['numOfTeams']);
    _firstPrize = snapshotData['firstPrize'] as String?;
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: 'kickmatch2')
      .collection('tournamentsList');

  static Stream<TournamentsListRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TournamentsListRecord.fromSnapshot(s));

  static Future<TournamentsListRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TournamentsListRecord.fromSnapshot(s));

  static TournamentsListRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TournamentsListRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TournamentsListRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TournamentsListRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TournamentsListRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TournamentsListRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTournamentsListRecordData({
  String? tournamentName,
  String? tournamentLocation,
  String? id,
  DateTime? tournamentStartDate,
  DateTime? tournamentEndDate,
  int? numOfTeams,
  String? firstPrize,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'tournamentName': tournamentName,
      'tournamentLocation': tournamentLocation,
      'ID': id,
      'tournamentStartDate': tournamentStartDate,
      'tournamentEndDate': tournamentEndDate,
      'numOfTeams': numOfTeams,
      'firstPrize': firstPrize,
    }.withoutNulls,
  );

  return firestoreData;
}

class TournamentsListRecordDocumentEquality
    implements Equality<TournamentsListRecord> {
  const TournamentsListRecordDocumentEquality();

  @override
  bool equals(TournamentsListRecord? e1, TournamentsListRecord? e2) {
    return e1?.tournamentName == e2?.tournamentName &&
        e1?.tournamentLocation == e2?.tournamentLocation &&
        e1?.id == e2?.id &&
        e1?.tournamentStartDate == e2?.tournamentStartDate &&
        e1?.tournamentEndDate == e2?.tournamentEndDate &&
        e1?.numOfTeams == e2?.numOfTeams &&
        e1?.firstPrize == e2?.firstPrize;
  }

  @override
  int hash(TournamentsListRecord? e) => const ListEquality().hash([
        e?.tournamentName,
        e?.tournamentLocation,
        e?.id,
        e?.tournamentStartDate,
        e?.tournamentEndDate,
        e?.numOfTeams,
        e?.firstPrize
      ]);

  @override
  bool isValidKey(Object? o) => o is TournamentsListRecord;
}
