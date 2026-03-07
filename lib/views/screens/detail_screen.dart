import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Thêm provider
import '../../models/recipe_model.dart';
import '../../providers/auth_provider.dart'; // Thêm AuthProvider
import 'recipe_form_screen.dart';

class DetailScreen extends StatelessWidget {
  final Recipe recipe;
  const DetailScreen({super.key, required this.recipe});

  // @override
  // Widget build(BuildContext context) {
  //   // Lấy thông tin user hiện tại từ AuthProvider
  //   final authProvider = context.read<AuthProvider>();

  //   // Kiểm tra xem ID người đăng bài có khớp với ID người đang đăng nhập không
  //   final bool isOwner = recipe.userId == authProvider.currentUserId;

  //   return Scaffold(
  //     appBar: AppBar(
  //       title: Text(recipe.title),
  //       actions: [
  //         // Logic: Nếu là chủ sở hữu (isOwner == true) thì mới hiện nút Edit
  //         if (isOwner)
  //           IconButton(
  //             icon: const Icon(Icons.edit),
  //             onPressed: () => Navigator.push(
  //               context,
  //               MaterialPageRoute(
  //                 builder: (_) => RecipeFormScreen(recipe: recipe),
  //               ),
  //             ),
  //           )
  //       ],
  //     ),
    @override
    Widget build(BuildContext context) {
      // Dùng watch để khi AuthProvider thay đổi (do load xong ID), UI sẽ vẽ lại ngay
      final authProvider = context.watch<AuthProvider>(); 
      
      // Debug thử xem ID có bị null không
      print("ID Bài viết: ${recipe.userId} | ID Người dùng: ${authProvider.currentUserId}");

      final bool isOwner = authProvider.currentUserId != null && 
                          recipe.userId == authProvider.currentUserId;

      return Scaffold(
        appBar: AppBar(
          title: Text(recipe.title),
          actions: [
            if (isOwner)
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RecipeFormScreen(recipe: recipe)),
                ),
              )
          ],
        ),
      body: SingleChildScrollView( // Thêm Scroll để tránh lỗi tràn màn hình khi mô tả dài
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'recipe-${recipe.id}',
              child: Container(
                width: double.infinity,
                color: Colors.grey[200], // Màu nền nhẹ nếu ảnh không lấp đầy
                child: (recipe.imagePath != null && File(recipe.imagePath!).existsSync())
                    ? AspectRatio(
                        aspectRatio: 3 / 2, // Tạo khung hình tỷ lệ 3:2 chuẩn
                        child: Image.file(
                          File(recipe.imagePath!),
                          fit: BoxFit.contain, // Dùng contain để thấy HẾT món ăn
                        ),
                      )
                    : const SizedBox(
                        height: 250,
                        child: Icon(Icons.image, size: 100, color: Colors.grey),
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(recipe.title,
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  Chip(
                      label: Text(recipe.category),
                      backgroundColor: Colors.orangeAccent),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.timer),
                      Text(" Thời gian nấu: ${recipe.cookingTime} phút"),
                    ],
                  ),
                  const Divider(height: 30),
                  const Text("Mô tả / Công thức:",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 10),
                  Text(recipe.description),
                  
                  // Thông báo nhỏ nếu không có quyền sửa (tùy chọn)
                  if (!isOwner)
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Text(
                        "",
                        style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
                      ),
                      // child: Icon(Icons.visibility_outlined, size: 16, color: Colors.grey)
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}