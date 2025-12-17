import 'package:flutter/material.dart';

class NavigationProvider extends ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void changeIndex(int newIndex) {
    if (_selectedIndex == newIndex) return;

    _selectedIndex = newIndex;
    notifyListeners();
  }
}
