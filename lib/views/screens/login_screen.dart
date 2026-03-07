import 'package:flutter/material.dart';
import 'package:foodapp/views/screens/main_screen.dart';
import 'package:foodapp/views/screens/register_screen.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userController = TextEditingController();
  final _passwordController = TextEditingController();
  // Biến kiểm soát ẩn/hiện mật khẩu
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.restaurant_menu, size: 80, color: Colors.green),
              const Text("Recipe App", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 32),
              TextFormField( // Ô NHẬP TÀI KHOẢN
                controller: _userController,
                decoration: const InputDecoration(labelText: "Tên đăng nhập", border: OutlineInputBorder(),
                  //Icon
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (v) => v!.isEmpty ? "Vui lòng nhập tên" : null,
              ),
              const SizedBox(height: 16),
              TextFormField( // Ô NHẬP MẬT KHẨU
                controller: _passwordController,
                obscureText: !_isPasswordVisible,
                decoration: InputDecoration(labelText: "Mật khẩu", border: OutlineInputBorder(),
                  // Icon
                  prefixIcon: Icon(Icons.lock),
                  // Icon ẩn/hiện mật khẩu
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      // CẬP NHẬT: Dùng setState để vẽ lại giao diện khi nhấn nút
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ),
                validator: (v) => v!.length < 6 ? "Mật khẩu tối thiểu 6 ký tự" : null,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    // Gọi hàm login thực tế từ AuthProvider
                    bool success = await context.read<AuthProvider>().login(
                      _userController.text, 
                      _passwordController.text
                    );
                    if (success) {
                      // 2. Nếu thành công thì chuyển hướng sang MainScreen
                      // Dùng pushReplacement để người dùng không bấm back quay lại trang login được
                      if (mounted) { // Kiểm tra mounted để tránh lỗi async trong flutter
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen())
                        );
                      } 
                    } else {
                      // 3. Nếu thất bại hiện thông báo lỗi
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Sai tài khoản mật khẩu!")),
                        );
                      }
                    }
                  }
                },
                child: const Text("Đăng nhập"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                  );
                },
                child: const Text("Chưa có tài khoản? Đăng ký ngay"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}