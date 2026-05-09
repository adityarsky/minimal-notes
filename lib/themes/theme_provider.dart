import 'package:flutter/material.dart';
import 'package:minimal_notes/themes/theme.dart';

class ThemeProvider with ChangeNotifier {
  //initial theme mode
  ThemeData _themeData = lightMode;
  //get current theme
  ThemeData get themeData => _themeData;
  //check if dark mode
  bool get isDarkMode => _themeData == darkMode;

  //set theme
  set themeData(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  //toggle theme
  void toggleTheme() {
    if (_themeData == lightMode) {
      themeData = darkMode;
    } else {
      themeData = lightMode;
    }
  }
}
