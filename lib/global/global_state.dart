import 'package:flutter/material.dart';

class GlobalState {
  static final GlobalState _instance = GlobalState._internal();

  String _username = "";
  String _password = "";
  bool _isLoggedIn = false;

  Color? _userAccentColor; // color para botones/destacados
  Color? _userBackgroundColor; // color pastel para fondos

  GlobalState._internal();

  static GlobalState get instance => _instance;

  String get username => _username;
  String get password => _password;
  bool get isLoggedIn => _isLoggedIn;
  Color get userAccentColor => _userAccentColor ?? Colors.blue;
  Color get userBackgroundColor => _userBackgroundColor ?? Colors.blue.shade50;

  static final List<_PredefinedUser> _allowedUsers = [
    _PredefinedUser(
      username: 'turquesa',
      password: '1234',
      accent: const Color(0xFF1ABC9C),
      background: const Color(0xFFE6F7F3),
    ),
    _PredefinedUser(
      username: 'azul',
      password: '1234',
      accent: Colors.blueAccent,
      background: const Color(0xFFE8F1FF),
    ),
    _PredefinedUser(
      username: 'naranja',
      password: '1234',
      accent: Colors.orangeAccent,
      background: const Color(0xFFFFF3E0),
    ),
    _PredefinedUser(
      username: 'julio',
      password: '1234',
      accent: const Color(0xFFDD0000),
      background: const Color(0xFFFFDDDD),
    ),
  ];

  bool setCredentials(String username, String password) {
    _PredefinedUser? match;
    for (final u in _allowedUsers) {
      if (u.username == username && u.password == password) {
        match = u;
        break;
      }
    }

    if (match == null) {
      _isLoggedIn = false;
      _username = "";
      _password = "";
      _userAccentColor = null;
      _userBackgroundColor = null;
      return false;
    }

    _username = match.username;
    _password = match.password;
    _isLoggedIn = true;
    _userAccentColor = match.accent;
    _userBackgroundColor = match.background;
    return true;
  }

  void logout() {
    _username = "";
    _password = "";
    _isLoggedIn = false;
    _userAccentColor = null;
    _userBackgroundColor = null;
  }

  bool validateSession() => _isLoggedIn && _username.isNotEmpty;
}

class _PredefinedUser {
  final String username;
  final String password;
  final Color accent;
  final Color background;

  const _PredefinedUser({
    required this.username,
    required this.password,
    required this.accent,
    required this.background,
  });
}
