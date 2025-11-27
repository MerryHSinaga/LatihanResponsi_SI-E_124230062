import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Future<bool> login(String username, String password) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? stored = prefs.getString("users");
    if (stored == null) return false;

    List users = jsonDecode(stored);

    final matched = users.firstWhere(
      (u) => u["username"] == username && u["password"] == password,
      orElse: () => null,
    );

    if (matched != null) {
      await prefs.setBool("loggedIn", true);
      await prefs.setString("currentUser", username);
      return true;
    }

    return false;
  }

  static Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool("loggedIn", false);
    await prefs.remove("currentUser");
  }
}
