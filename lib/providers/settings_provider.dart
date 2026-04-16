import 'package:flutter/material.dart';

class SettingsProvider with ChangeNotifier {
  bool _isDarkMode = false;
  bool _isNotificationEnabled = true;

  bool get isDarkMode => _isDarkMode;
  bool get isNotificationEnabled => _isNotificationEnabled;

  void toggleTheme(bool value) {
    _isDarkMode = value;
    notifyListeners(); // Cập nhật toàn bộ ứng dụng khi đổi màu nền
  }

  void toggleNotifications(bool value) {
    _isNotificationEnabled = value;
    notifyListeners();
  }
}