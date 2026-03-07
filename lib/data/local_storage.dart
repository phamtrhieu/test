import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  // Khai báo các Key để lưu trữ
  static const String _darkModeKey = "isDarkMode";
  static const String _loginKey = "isLoggedIn"; // Đây là biến bạn bị gạch chân

  // --- Xử lý Dark Mode ---
  static Future<void> setDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, value);
  }

  static Future<bool> getDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_darkModeKey) ?? false;
  }

  // --- Xử lý Trạng thái Đăng nhập (Sử dụng _loginKey tại đây) ---
  static Future<void> setLoginStatus(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loginKey, value); // Đã sử dụng biến ở đây, sẽ hết gạch đỏ
  }

  static Future<bool> getLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_loginKey) ?? false; // Đã sử dụng biến ở đây
  }
}