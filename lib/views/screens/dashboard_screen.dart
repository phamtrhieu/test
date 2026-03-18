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
    final auth = context.read<AuthProvider>();
    final currentUserId = auth.currentUserId;
    final displayList = recipeProvider.filteredRecipes
        .where((item) => item.userId == currentUserId)
        .toList();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Sổ Tay Món Ăn"),
        automaticallyImplyLeading: false,
        actions: [
          // Settings button
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF2C2C2C) : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.settings_outlined, size: 20),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(65),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: TextField(
              onChanged: (val) => recipeProvider.searchRecipes(val),
              decoration: InputDecoration(
                hintText: "Tìm kiếm món ăn...",
                prefixIcon: const Icon(Icons.search, size: 22),
                filled: true,
                fillColor: isDark ? const Color(0xFF2C2C2C) : Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 1.5),
                ),
              ),
            ),
          ),
        ),
      ),

      // ===== BODY =====
      body: recipeProvider.isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF2E7D32)))
          : displayList.isEmpty
              ? _buildEmptyState(context)
              : _buildRecipeList(context, displayList, currentUserId),
    );
  }

  // ===== EMPTY STATE =====
  Widget _buildEmptyState(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32).withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.restaurant_outlined,
                size: 60,
                color: Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Sổ tay đang trống",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : const Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Hãy thêm món ăn ngon đầu tiên\ncủa bạn!",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade500, fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RecipeFormScreen()),
              ),
              icon: const Icon(Icons.add_rounded),
              label: const Text("THÊM MÓN ĐẦU TIÊN"),
            ),
          ],
        ),
      ),
    );
  }

  // ===== RECIPE LIST =====
  Widget _buildRecipeList(BuildContext context, List displayList, int? currentUserId) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      children: [
        // Danh sách món ăn
        ...displayList.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailScreen(recipe: item)),
              ),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200,
                  ),
                ),
                child: Row(
                  children: [
                    Hero(
                      tag: 'recipe-${item.id}',
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: (item.imagePath != null && File(item.imagePath!).existsSync())
                            ? Image.file(File(item.imagePath!), width: 70, height: 70, fit: BoxFit.cover)
                            : Container(
                                width: 70, height: 70,
                                color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
                                child: Icon(Icons.fastfood, color: Colors.grey.shade400),
                              ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.title,
                            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                            maxLines: 1, overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(children: [
                            Icon(Icons.category_outlined, size: 14, color: Colors.grey.shade500),
                            const SizedBox(width: 4),
                            Text(item.category, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                            const SizedBox(width: 10),
                            Icon(Icons.timer_outlined, size: 14, color: Colors.grey.shade500),
                            const SizedBox(width: 3),
                            Text("${item.cookingTime} phút", style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                          ]),
                        ],
                      ),
                    ),
                    if (currentUserId == item.userId)
                      IconButton(
                        icon: Icon(Icons.delete_outlined, color: Colors.red.shade400, size: 20),
                        onPressed: () => _confirmDelete(context, item.id!),
                      ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),

        // --- NÚT THÊM MÓN Ở CUỐI DANH SÁCH ---
        Padding(
          padding: const EdgeInsets.only(top: 6, bottom: 10),
          child: ElevatedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RecipeFormScreen()),
            ),
            icon: const Icon(Icons.add_rounded),
            label: const Text("THÊM MÓN ĂN MỚI"),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  void _confirmDelete(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Xác nhận xóa"),
        content: const Text("Bạn có muốn xóa món ăn này không?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Hủy")),
          ElevatedButton(
            onPressed: () {
              context.read<RecipeProvider>().removeRecipe(id);
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              minimumSize: const Size(80, 40),
            ),
            child: const Text("Xóa"),
          ),
        ],
      ),
    );
  }
}