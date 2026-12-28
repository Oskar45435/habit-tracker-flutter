import 'package:flutter/material.dart';

class ProviderAuthorizationscreen with ChangeNotifier {

bool _isPassword = true;
bool get isPassword => _isPassword;

String? _email = '';
String? get Email => _email;
void isPasswords() {
  _isPassword =! _isPassword;
  notifyListeners();
}
void isEmails(String value) {
  _email = value;
  notifyListeners();

}
void submitform() {
  print("Он зареган $_email");
}
}