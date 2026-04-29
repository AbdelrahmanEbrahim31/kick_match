import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'my_bookings_widget.dart' show MyBookingsWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MyBookingsModel extends FlutterFlowModel<MyBookingsWidget> {
  ///  Local state fields for this page.

  List<String> idsToGet = [];
  void addToIdsToGet(String item) => idsToGet.add(item);
  void removeFromIdsToGet(String item) => idsToGet.remove(item);
  void removeAtIndexFromIdsToGet(int index) => idsToGet.removeAt(index);
  void insertAtIndexInIdsToGet(int index, String item) =>
      idsToGet.insert(index, item);
  void updateIdsToGetAtIndex(int index, Function(String) updateFn) =>
      idsToGet[index] = updateFn(idsToGet[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // Stores action output result for [Firestore Query - Query a collection] action in ChoiceChips widget.
  List<BookingRecord>? currentBooking;
  // Stores action output result for [Firestore Query - Query a collection] action in ChoiceChips widget.
  List<FieldsRecord>? myBookedFeild;
  // Stores action output result for [Firestore Query - Query a collection] action in ChoiceChips widget.
  List<TournamentsListRecord>? myBookedTournment;
  // Stores action output result for [Firestore Query - Query a collection] action in ChoiceChips widget.
  List<JoinedMatchesRecord>? jionedMatches;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
