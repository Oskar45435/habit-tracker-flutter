import 'package:flutter/material.dart';

class ProviderScreen2 with ChangeNotifier {

  final List<dynamic> _treker = [];

List<dynamic> get treker => _treker;

final List<dynamic> _number = [];
List<dynamic> get number => _number;
void isRemove(int index) {


  _treker.removeAt(index);
  notifyListeners();
}

}