import 'package:flutter/material.dart';


class HomeBottomnavigationbar with ChangeNotifier {

int _currentindex = 0;
int get currentindex => _currentindex;

void bottomnavigationtask(int index) {
_currentindex = index;
notifyListeners();
}
} 