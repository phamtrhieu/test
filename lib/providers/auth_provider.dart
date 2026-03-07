import 'package:flutter/material.dart';
import 'package:foodapp/data/database_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

// class AuthProvider with ChangeNotifier {
//   bool _isLoggedIn = false;
//   bool get isLoggedIn => _isLoggedIn;
//   bool _isDarkMode = false;
//   bool get isDarkMode => _isDarkMode;
//   int? _currentUserId; // Lưu id người dùng phân quyền
//   int? get currentUserId => _currentUserId;

//   AuthProvider() { _checkLogin(); _loadSettings(); }

//   void _loadSettings() async {
//     final prefs = await SharedPreferences.getInstance();
//     _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
//     _isDarkMode = prefs.getBool('isDarkMode') ?? false;
//     _currentUserId = prefs.getInt('userId');
//     notifyListeners();
//   }

//   void _checkLogin() async {
//     final prefs = await SharedPreferences.getInstance();
//     _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
//     notifyListeners();
//   }

//   void toggleTheme() async {
//     _isDarkMode = !_isDarkMode;
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('isDarkMode', _isDarkMode);
//     notifyListeners(); // Báo cho MaterialApp đổi màu
//   }

//   // Đăng nhập thực tế (Kiểm tra Database)
//   Future<bool> login(String username, String password) async {
//     final user = await DatabaseHelper.instance.getUser(username, password);
//     if (user != null) {
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setBool('isLoggedIn', true);
//       await prefs.setInt('userId', user['id']);
      
//       _isLoggedIn = true;
//       _currentUserId = user['id'];
//       notifyListeners();
//       return true;
//     }
//     return false;
//   }

//   Future<bool> register(String username, String password) async {
//     try {
//       // Gọi hàm register từ DatabaseHelper mà chúng ta đã viết ở Bước 1
//       await DatabaseHelper.instance.register(username, password);
//       return true;
//     } catch (e) {
//       return false; // Trả về false nếu username đã tồn tại (UNIQUE)
//     }
//   }

//   void logout() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.clear(); // Xóa sạch session
//     _isLoggedIn = false;
//     _currentUserId = null;
//     notifyListeners();
//   }
// }
class AuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;
  int? _currentUserId;
  int? get currentUserId => _currentUserId;
  String? _currentUserName;
  String? get currentUserName => _currentUserName;

  AuthProvider() {
    _initAuth(); // Gộp chung vào 1 hàm khởi tạo duy nhất
  }

  Future<void> _initAuth() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    // Lấy Id đã lưu
    _currentUserId = prefs.getInt('userId');
    // Lấy tên đã lưu
    _currentUserName = prefs.getString('userName');
    notifyListeners();
  }

  void toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    final user = await DatabaseHelper.instance.getUser(username, password);
    if (user != null) {
      final prefs = await SharedPreferences.getInstance();
      _currentUserId = user['id']; // Gán ID trước
      _currentUserName = username; // Lưu tên vào biến tạm thời
      _isLoggedIn = true;
      
      await prefs.setBool('isLoggedIn', true);
      await prefs.setInt('userId', _currentUserId!);
      await prefs.setString('username', username); // Lưu tên vào máy
      
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> register(String username, String password) async {
  try {
    // Chỉ thực hiện ghi vào DB, không gán dữ liệu vào biến toàn cục (_isLoggedIn)
    final id = await DatabaseHelper.instance.register(username, password);
    
    if (id > 0) {
      print("Đăng ký thành công User ID: $id");
      return true; // Trả về true để màn hình Register biết mà quay về Login
    }
    return false;
  } catch (e) {
    print("Lỗi đăng ký (có thể trùng username): $e");
    return false; 
  }
}

  // SỬA LẠI: Xóa sạch dữ liệu và đảm bảo biến về null
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); 
    _isLoggedIn = false;
    _currentUserId = null;
    _currentUserName = null; // Xóa tên khi thoát
    notifyListeners();
  }
}