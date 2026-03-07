import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/recipe_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lấy thông tin user từ AuthProvider
    final auth = context.watch<AuthProvider>();
    // Lấy danh sách món ăn từ RecipeProvider để đếm số lượng
    final recipeProvider = context.watch<RecipeProvider>();
    // Lọc món ăn theo Id người dùng
    final userRecipes = recipeProvider.recipes.where((recipe) => recipe.userId == auth.currentUserId).toList();
    // Thời gian
    DateTime now = DateTime.now();
    String joinDate = "${now.day}/${now.month}/${now.year}";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Trang cá nhân"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            // 1. Ảnh đại diện mặc định
            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.green,
              child: Icon(Icons.person, size: 70, color: Colors.white),
            ),
            const SizedBox(height: 20),
            
            // 2. Tên người dùng (Lấy từ AuthProvider)
            Text(
              auth.currentUserName ?? "Người dùng", 
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text("Thành viên ẩm thực", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            const Divider(),

            // 3. Hiển thị các thông tin chi tiết bằng ListTile
            // Lấy ID người dùng
            // ListTile(
            //   leading: const Icon(Icons.badge_outlined),
            //   title: const Text("ID Tài khoản"),
            //   subtitle: Text(auth.currentUserId?.toString() ?? "N/A"),
            // ),
            ListTile(
              leading: const Icon(Icons.today),
              title: const Text("Phiên đăng nhập"),
              subtitle: Text("Ngày: $joinDate"),
            ),
            ListTile(
              leading: const Icon(Icons.restaurant),
              title: const Text("Món ăn đã đóng góp"),
              // Đếm tổng số bài đăng hiện có trong App
              trailing: Chip(
                label: Text(
                  "${userRecipes.length}",
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: Colors.green,
              ),
            ),
            const Divider(),
            
            // Thêm một câu châm ngôn cho "ngầu"
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                "\"Nấu ăn là nghệ thuật, và người nấu ăn là một nghệ sĩ.\"",
                textAlign: TextAlign.center,
                style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}