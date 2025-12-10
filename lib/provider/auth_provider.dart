import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:module/models/user.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;
  UserModel? get user => _user;

  bool get isAuthenticated => _user != null;

  Future<bool> tryAutoLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('loggedInUser');
    if (username == null) return false;
    final box = Hive.box('users');
    final map = box.get(username);
    if (map == null) return false;
    _user = UserModel.fromMap(Map<dynamic, dynamic>.from(map));
    notifyListeners();
    return true;
  }

  Future<bool> register(UserModel u) async {
    final box = Hive.box('users');
    if (box.containsKey(u.username)) return false;
    await box.put(u.username, u.toMap());
    return true;
  }

  Future<bool> login(String username, String password) async {
    final box = Hive.box('users');
    final map = box.get(username);
    if (map == null) return false;
    final user = UserModel.fromMap(Map<dynamic, dynamic>.from(map));
    if (user.password != password) return false;
    _user = user;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('loggedInUser', username);
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('loggedInUser');
    notifyListeners();
  }

  Future<bool> updateProfile(UserModel updated) async {
    final box = Hive.box('users');
    if (!box.containsKey(updated.username)) return false;
    await box.put(updated.username, updated.toMap());
    _user = updated;
    notifyListeners();
    return true;
  }
}
