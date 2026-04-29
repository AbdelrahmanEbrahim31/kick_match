import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BookingRecord extends FirestoreRecord {
  BookingRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "FieldOrTournamentId" field.
  String? _fieldOrTournamentId;
  String get fieldOrTournamentId => _fieldOrTournamentId ?? '';
  bool hasFieldOrTournamentId() => _fieldOrTournamentId != null;

  // "userID" field.
  String? _userID;
  String get userID => _userID ?? '';
  bool hasUserID() => _userID != null;

  // "bookingType" field.
  String? _bookingType;
  String get bookingType => _bookingType ?? '';
  bool hasBookingType() => _bookingType != null;

  // "Date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  void _initializeFields() {
    _fieldOrTournamentId = snapshotData['FieldOrTournamentId'] as String?;
    _userID = snapshotData['userID'] as String?;
    _bookingType = snapshotData['bookingType'] as String?;
    _date = snapshotData['Date'] as DateTime?;
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: 'kickmatch2')
      .collection('booking');

  static Stream<BookingRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BookingRecord.fromSnapshot(s));

  static Future<BookingRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BookingRecord.fromSnapshot(s));

  static BookingRecord fromSnapshot(DocumentSnapshot snapshot) =>
      BookingRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BookingRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BookingRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BookingRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BookingRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBookingRecordData({
  String? fieldOrTournamentId,
  String? userID,
  String? bookingType,
  DateTime? date,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'FieldOrTournamentId': fieldOrTournamentId,
      'userID': userID,
      'bookingType': bookingType,
      'Date': date,
    }.withoutNulls,
  );

  return firestoreData;
}

class BookingRecordDocumentEquality implements Equality<BookingRecord> {
  const BookingRecordDocumentEquality();

  @override
  bool equals(BookingRecord? e1, BookingRecord? e2) {
    return e1?.fieldOrTournamentId == e2?.fieldOrTournamentId &&
        e1?.userID == e2?.userID &&
        e1?.bookingType == e2?.bookingType &&
        e1?.date == e2?.date;
  }

  @override
  int hash(BookingRecord? e) => const ListEquality()
      .hash([e?.fieldOrTournamentId, e?.userID, e?.bookingType, e?.date]);

  @override
  bool isValidKey(Object? o) => o is BookingRecord;
}
