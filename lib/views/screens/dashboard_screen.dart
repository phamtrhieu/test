import 'dart:io';
import 'package:flutter/material.dart';
import 'package:foodapp/providers/auth_provider.dart';
import 'package:foodapp/views/screens/settings_screen.dart';
import 'package:provider/provider.dart';
import '../../providers/recipe_provider.dart';
import 'recipe_form_screen.dart';
import 'detail_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
      Provider.of<RecipeProvider>(context, listen: false).loadRecipes()
    );
  }

  @override
  Widget build(BuildContext context) {
    final recipeProvider = context.watch<RecipeProvider>();
    final currentUserId = context.read<AuthProvider>().currentUserId;
    final displayList = recipeProvider.filteredRecipes.where((item) => item.userId == currentUserId).toList();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sổ Tay Món Ăn"),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              onChanged: (val) => recipeProvider.searchRecipes(val),
              decoration: InputDecoration(
                hintText: "Tìm kiếm món ăn...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Theme.of(context).cardColor,
              ),
            ),
          ),
        ),
      ),
      // --- BODY: ListView THƯỜNG ---
      body: recipeProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : displayList.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(30.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // 1. Icon
                        Icon(
                          Icons.restaurant,
                          size: 100,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 20),

                        // 2. Nội dung
                        Text(
                          "Sổ tay của bạn đang trống",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Hãy thêm món ăn ngon đầu tiên của bạn!",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey[500]),
                        ),
                        const SizedBox(height: 30),

                        // 3. Nút thêm bài đăng
                        SizedBox(
                          width: 200, 
                          child: _buildAddButton(context),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView( // Dùng ListView thường để chèn thêm Widget vào cuối danh sách dễ dàng
                  children: [
                    // Hiển thị danh sách món ăn hiện có
                    ...displayList.map((item) {
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: ListTile(
                          leading: Hero(
                            tag: 'recipe-${item.id}',
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: (item.imagePath != null && File(item.imagePath!).existsSync())
                                  ? Image.file(File(item.imagePath!), width: 50, height: 50, fit: BoxFit.cover)
                                  : Container(
                                      width: 50, height: 50,
                                      color: Colors.grey[300],
                                      child: const Icon(Icons.fastfood),
                                    ),
                            ),
                          ),
                          title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text("${item.category} • ${item.cookingTime} phút"),
                          onTap: () => Navigator.push(
                            context, 
                            MaterialPageRoute(builder: (_) => DetailScreen(recipe: item))
                          ),
                          trailing: currentUserId == item.userId
                            ? IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _confirmDelete(context, item.id!),
                              )
                            : null, 
                        ),
                      );
                    }).toList(),

                    // --- CHÈN NÚT THÊM MÓN VÀO CUỐI DANH SÁCH ---
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: _buildAddButton(context),
                    ),
                    
                    const SizedBox(height: 30), // Tạo khoảng trống cuối trang để không bị sát mép
                  ],
                ),
    );
  }

  // --- HÀM BỔ SUNG: TẠO GIAO DIỆN NÚT THÊM MÓN (GIỮ NGUYÊN LOGIC CỦA BẠN) ---
  Widget _buildAddButton(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () => Navigator.push(
        context, 
        MaterialPageRoute(builder: (_) => const RecipeFormScreen())
      ),
      icon: const Icon(Icons.add),
      label: const Text("THÊM MÓN ĂN MỚI", style: TextStyle(fontWeight: FontWeight.bold)),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green, // Màu xanh chủ đạo
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 50), // Nút rộng hết chiều ngang màn hình
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
      ),
    );
  }

  void _confirmDelete(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Xác nhận"),
        content: const Text("Bạn có muốn xóa món ăn này không?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Hủy")),
          ElevatedButton(
            onPressed: () {
              context.read<RecipeProvider>().removeRecipe(id);
              Navigator.pop(ctx);
            },
            child: const Text("Xóa"),
          ),
        ],
      ),
    );
  }
}