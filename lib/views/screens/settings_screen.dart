import 'package:flutter/material.dart';
import 'package:foodapp/views/screens/login_screen.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import 'profile_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dùng watch ở đây để cập nhật cái Switch Dark Mode thôi
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Cài đặt"),
        // Nút Back mặc định của Flutter sẽ gọi Navigator.pop(context)
        // Nó sẽ đưa bạn về Dashboard vì Dashboard là trang trước đó.
      ),
      body: ListView(
        children: [
          // Profile
          ListTile(
            title: const Text("Thông tin cá nhân"),
            leading: const Icon(Icons.person_outline),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Điều hướng sang trang Profile
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
          ),
          //const Divider(), // Đường kẻ
          // DarkMode
          SwitchListTile(
            title: const Text("Chế độ nền tối"),
            secondary: const Icon(Icons.dark_mode),
            value: auth.isDarkMode,
            onChanged: (val) => auth.toggleTheme(),
          ),
          // Đăng xuất
          ListTile(
            title: const Text("Đăng xuất"),
            leading: const Icon(Icons.logout, color: Colors.red),
            onTap: () => _showLogoutDialog(context),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Xác nhận"),
        content: const Text("Bạn có chắc chắn muốn đăng xuất?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Hủy")),
          TextButton(
            onPressed: () async {
              // 1. Đóng cái Dialog trước
              Navigator.pop(ctx); 
              
              // 2. Thực hiện xóa dữ liệu trong AuthProvider
              await Provider.of<AuthProvider>(context, listen: false).logout();
              
              // 3. ĐUỔI người dùng ra màn hình Login và XÓA sạch lịch sử các trang trước
              if (context.mounted) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false, // false nghĩa là xóa sạch sành sanh các trang cũ
                );
              }
            }, 
            child: const Text("Đăng xuất", style: TextStyle(color: Colors.red))
          ),
        ],
      ),
    );
  }
}