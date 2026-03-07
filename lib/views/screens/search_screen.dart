import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/recipe_provider.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Lắng nghe sự thay đổi từ RecipeProvider
    final recipeProvider = context.watch<RecipeProvider>();
    final results = recipeProvider.filteredRecipes;

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          autofocus: true, // Tự động mở bàn phím khi vào trang
          decoration: const InputDecoration(
            hintText: "Nhập tên món ăn...",
            border: InputBorder.none,
          ),
          onChanged: (val) => recipeProvider.searchRecipes(val),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _searchController.clear();
              recipeProvider.searchRecipes(""); // Reset tìm kiếm
            },
          )
        ],
      ),
      body: results.isEmpty
          ? const Center(child: Text("Không tìm thấy món ăn nào."))
          : ListView.builder(
              itemCount: results.length,
              itemBuilder: (ctx, i) {
                final item = results[i];
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: (item.imagePath != null && File(item.imagePath!).existsSync())
                        ? Image.file(File(item.imagePath!), width: 50, height: 50, fit: BoxFit.cover)
                        : const Icon(Icons.fastfood, size: 50),
                  ),
                  title: Text(item.title),
                  subtitle: Text(item.category),
                  onTap: () => Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (_) => DetailScreen(recipe: item))
                  ),
                );
              },
            ),
    );
  }
}