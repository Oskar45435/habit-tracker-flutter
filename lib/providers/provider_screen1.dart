import 'package:flutter/material.dart';

class ProviderScreen1 with ChangeNotifier {


 final List<bool> _isCheck = [];
List<bool> get isCheck => _isCheck;

 List<dynamic> _treker = [];

List<dynamic> get treker => _treker;
final List<dynamic> _number = [];
List<dynamic> get number => _number;




final String? _text = '';
String? get text => _text;

final bool _isList = true;
bool get isList => _isList;









String? _item;
String? get item => _item;

String? _items;
String? get items => _items;

  bool _Color = true;
 bool get Color => _Color;

 void isColor() {
  _Color =! _Color;
  notifyListeners();
 }
void isChecking (int index) {
_isCheck[index] =! _isCheck[index];

notifyListeners();
}

void isTreker(dynamic number) {
  _treker.add(number);
  notifyListeners();
}

void isTrekers(dynamic numbers) {
  _number.add(numbers);
  
  notifyListeners();
}
void isTexts(String value) {
  _text == value;
  notifyListeners();
}



void isRemove(int index) {


  _treker.removeAt(index);
  notifyListeners();
}
void isClear() {
  _treker.clear();
  notifyListeners();
}

void isString(int index,String item) {
_treker[index] = item;

  notifyListeners();
}

void isStrings(int index,String item) {
_number[index] = item;

  notifyListeners();
}

void isLists() {
  _isList != _isList;
  notifyListeners();
}

void isForm(String value) {
  _item == value;
  notifyListeners();
}



}
