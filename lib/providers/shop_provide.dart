import 'package:flutter/material.dart';



class MyClass with ChangeNotifier {

String _email = '';
String get email => _email;
int? _number;

int? get number => _number;

String? _text;
String? get text => _text;
bool _ispassword = true;

bool get ispassword => _ispassword;


void setEmail(String value) {
  _email = value;

  notifyListeners();
}
void setInt(int numbers) {
 
  _number = numbers;
 
  notifyListeners();
}
void submitForm() {
  print('поле успешно отправлено $_email');
 
  
}
void textString(String text) {
  _text == text;
  notifyListeners();
}
void isPassword() {
  _ispassword =!_ispassword;
  notifyListeners();
}


  
}