import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _username = '';
  String get username => _username;
  set username(String value) {
    _username = value;
  }

  int _playerNum = 0;
  int get playerNum => _playerNum;
  set playerNum(int value) {
    _playerNum = value;
  }

  List<DocumentReference> _playesrsList = [];
  List<DocumentReference> get playesrsList => _playesrsList;
  set playesrsList(List<DocumentReference> value) {
    _playesrsList = value;
  }

  void addToPlayesrsList(DocumentReference value) {
    playesrsList.add(value);
  }

  void removeFromPlayesrsList(DocumentReference value) {
    playesrsList.remove(value);
  }

  void removeAtIndexFromPlayesrsList(int index) {
    playesrsList.removeAt(index);
  }

  void updatePlayesrsListAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    playesrsList[index] = updateFn(_playesrsList[index]);
  }

  void insertAtIndexInPlayesrsList(int index, DocumentReference value) {
    playesrsList.insert(index, value);
  }

  DocumentReference? _playerData;
  DocumentReference? get playerData => _playerData;
  set playerData(DocumentReference? value) {
    _playerData = value;
  }
}
