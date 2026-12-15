import 'package:flutter/material.dart';
import '../models/user_model.dart';

class _Account {
  final String name;
  final String email;
  final String password;
  final String role;

  _Account({
    required this.name,
    required this.email,
    required this.password,
    this.role = 'customer',
  });
}

class UserProvider with ChangeNotifier {
  UserModel? _user;
  int _nextId = 1;

  final List<_Account> _accounts = [
    _Account(
      name: 'Administrator',
      email: 'admin@petshop.rs',
      password: 'Admin12345',
      role: 'admin',
    ),
  ];

  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get isAdmin => _user?.isAdmin ?? false;

  static final RegExp passwordRule =
      RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$');

  Future<String?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final e = email.trim().toLowerCase();
    final index =
        _accounts.indexWhere((a) => a.email == e && a.password == password);
    if (index == -1) return 'Pogrešan email ili lozinka.';
    final acc = _accounts[index];
    _user = UserModel(
      id: 'u${index + 1}',
      name: acc.name,
      email: acc.email,
      role: acc.role,
    );
    notifyListeners();
    return null;
  }

  Future<String?> register(String name, String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final e = email.trim().toLowerCase();
    if (_accounts.any((a) => a.email == e)) {
      return 'Korisnik sa ovim emailom već postoji.';
    }
    _nextId++;
    _accounts.add(_Account(name: name.trim(), email: e, password: password));
    return login(e, password);
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}