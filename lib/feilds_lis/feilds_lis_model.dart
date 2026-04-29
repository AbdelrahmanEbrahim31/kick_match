import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_autocomplete_options_list.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'feilds_lis_widget.dart' show FeildsLisWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FeildsLisModel extends FlutterFlowModel<FeildsLisWidget> {
  ///  Local state fields for this page.

  String? selectedCity;

  String? search;

  List<FieldsRecord> filterdList = [];
  void addToFilterdList(FieldsRecord item) => filterdList.add(item);
  void removeFromFilterdList(FieldsRecord item) => filterdList.remove(item);
  void removeAtIndexFromFilterdList(int index) => filterdList.removeAt(index);
  void insertAtIndexInFilterdList(int index, FieldsRecord item) =>
      filterdList.insert(index, item);
  void updateFilterdListAtIndex(int index, Function(FieldsRecord) updateFn) =>
      filterdList[index] = updateFn(filterdList[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for searchField widget.
  final searchFieldKey = GlobalKey();
  FocusNode? searchFieldFocusNode;
  TextEditingController? searchFieldTextController;
  String? searchFieldSelectedOption;
  String? Function(BuildContext, String?)? searchFieldTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in searchField widget.
  List<FieldsRecord>? searchQ;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // Stores action output result for [Firestore Query - Query a collection] action in ChoiceChips widget.
  List<FieldsRecord>? allQ;
  // Stores action output result for [Firestore Query - Query a collection] action in ChoiceChips widget.
  List<FieldsRecord>? cityQ;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchFieldFocusNode?.dispose();
  }
}
