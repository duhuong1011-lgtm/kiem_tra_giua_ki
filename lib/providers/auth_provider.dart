import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  bool _isAuthenticated = false;
  String? _username;

  bool get isAuthenticated => _isAuthenticated;
  String? get username => _username;

  // Giả lập đăng nhập
  Future<bool> login(String username, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Giả lập độ trễ mạng
    if (username.isNotEmpty && password.length >= 6) {
      _isAuthenticated = true;
      _username = username;
      notifyListeners();
      return true;
    }
    return false;
  }

  // Giả lập đăng ký
  Future<bool> register(String username, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    if (username.isNotEmpty && email.contains('@') && password.length >= 6) {
      // Trong thực tế sẽ lưu vào DB, ở đây ta chỉ giả lập thành công
      return true;
    }
    return false;
  }

  void logout() {
    _isAuthenticated = false;
    _username = null;
    notifyListeners();
  }
}
