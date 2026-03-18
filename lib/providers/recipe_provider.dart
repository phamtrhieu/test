import 'package:flutter/material.dart';
import '../data/database_helper.dart';
import '../models/recipe_model.dart';

class RecipeProvider with ChangeNotifier {
  List<Recipe> _recipes = [];
  List<Recipe> _filteredRecipes = [];
  bool _isLoading = false;
  String? _selectedCategory;
  String _searchQuery = '';

  List<Recipe> get recipes => _filteredRecipes.isEmpty && _recipes.isNotEmpty ? _recipes : _filteredRecipes;
  List<Recipe> get filteredRecipes => _filteredRecipes;
  bool get isLoading => _isLoading;
  String? get selectedCategory => _selectedCategory;

  // Tải danh sách món ăn
  Future<void> loadRecipes() async {
    _isLoading = true;
    notifyListeners();

    // 1. Lấy dữ liệu thô (List Map) từ Database
    final rawData = await DatabaseHelper.instance.readAll();

    // 2. Chuyển đổi List Map thành List<Recipe> bằng hàm từ .fromMap đã viết ở Model
    _recipes = rawData.map((map) => Recipe.fromMap(map)).toList();

    _applyFilters();
    _isLoading = false;
    notifyListeners();
  }

  // Lọc theo danh mục
  void filterByCategory(String? category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  // Tìm kiếm món ăn (Điểm cộng)
  void searchRecipes(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  // Áp dụng cả 2 bộ lọc (tìm kiếm + danh mục)
  void _applyFilters() {
    List<Recipe> result = _recipes;

    // Lọc theo danh mục
    if (_selectedCategory != null && _selectedCategory!.isNotEmpty) {
      result = result.where((r) => r.category == _selectedCategory).toList();
    }

    // Lọc theo từ khóa tìm kiếm
    if (_searchQuery.isNotEmpty) {
      result = result
          .where((r) => r.title.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    _filteredRecipes = result;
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