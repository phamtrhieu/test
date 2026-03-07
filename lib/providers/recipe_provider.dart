import 'package:flutter/material.dart';
import '../data/database_helper.dart';
import '../models/recipe_model.dart';

class RecipeProvider with ChangeNotifier {
  List<Recipe> _recipes = [];
  List<Recipe> _filteredRecipes = [];
  bool _isLoading = false;

  List<Recipe> get recipes => _filteredRecipes.isEmpty && _recipes.isNotEmpty ? _recipes : _filteredRecipes;
  List<Recipe> get filteredRecipes => _filteredRecipes;
  bool get isLoading => _isLoading;

  // Tải danh sách món ăn
  Future<void> loadRecipes() async {
    _isLoading = true;
    notifyListeners();

    // 1. Lấy dữ liệu thô (List Map) từ Database
    final rawData = await DatabaseHelper.instance.readAll();

    // 2. Chuyển đổi List Map thành List<Recipe> bằng hàm từ .fromMap đã viết ở Model
    _recipes = rawData.map((map) => Recipe.fromMap(map)).toList();

    _filteredRecipes = _recipes;
    _isLoading = false;
    notifyListeners();
  }

  // Tìm kiếm món ăn (Điểm cộng)
  void searchRecipes(String query) {
    if (query.isEmpty) {
      _filteredRecipes = _recipes;
    } else {
      _filteredRecipes = _recipes
          .where((r) => r.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  // Future<void> addRecipe(Recipe recipe) async {
  //   await DatabaseHelper.instance.create(recipe);
  //   await loadRecipes();
  // }
  Future<void> addRecipe(Recipe recipe) async {
    try {
      await DatabaseHelper.instance.create(recipe);
      // Sau khi insert vào DB, phải gọi load lại ngay lập tức
      await loadRecipes(); 
      print("Thêm món thành công và đã load lại danh sách");
    } catch (e) {
      print("Lỗi khi thêm món: $e");
    }
  }

  Future<void> updateRecipe(Recipe recipe) async {
    await DatabaseHelper.instance.update(recipe);
    await loadRecipes();
  }

  Future<void> removeRecipe(int id) async {
    await DatabaseHelper.instance.delete(id);
    await loadRecipes();
  }
}