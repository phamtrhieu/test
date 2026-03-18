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
  bool _hasSearched = false;
  String? _selectedCategory;

  final List<String> _categories = [
    'Món chính', 'Món khai vị', 'Món xào', 'Món chiên',
    'Món nướng', 'Món hấp', 'Lẩu', 'Salad',
    'Tráng miệng', 'Bánh kem', 'Đồ uống',
  ];

  final List<Map<String, dynamic>> _trendingSearches = [
    {'keyword': 'Phở bò', 'icon': Icons.trending_up, 'count': '2.1k'},
    {'keyword': 'Bánh mì', 'icon': Icons.trending_up, 'count': '1.8k'},
    {'keyword': 'Bún bò Huế', 'icon': Icons.trending_up, 'count': '1.5k'},
    {'keyword': 'Cơm tấm', 'icon': Icons.trending_up, 'count': '1.3k'},
    {'keyword': 'Gỏi cuốn', 'icon': Icons.trending_up, 'count': '980'},
  ];

  final List<Map<String, dynamic>> _popularDishes = [
    {'name': 'Phở Hà Nội', 'category': 'Món chính', 'emoji': '🍜'},
    {'name': 'Bánh xèo', 'category': 'Món chiên', 'emoji': '🥞'},
    {'name': 'Chè bưởi', 'category': 'Tráng miệng', 'emoji': '🍧'},
    {'name': 'Trà sữa', 'category': 'Đồ uống', 'emoji': '🧋'},
    {'name': 'Bò lúc lắc', 'category': 'Món xào', 'emoji': '🥩'},
    {'name': 'Bánh cuốn', 'category': 'Món hấp', 'emoji': '🫔'},
  ];

  @override
  void dispose() {
    _searchController.dispose();
    Provider.of<RecipeProvider>(context, listen: false).searchRecipes("");
    super.dispose();
  }

  void _searchFor(String text) {
    _searchController.text = text;
    Provider.of<RecipeProvider>(context, listen: false).searchRecipes(text);
    setState(() => _hasSearched = true);
  }

  @override
  Widget build(BuildContext context) {
    final recipeProvider = context.watch<RecipeProvider>();
    final allRecipes = recipeProvider.recipes;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Lọc kết quả theo search + category
    var results = recipeProvider.filteredRecipes;
    if (_selectedCategory != null) {
      results = results.where((r) => r.category == _selectedCategory).toList();
    }

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: "Nhập tên món ăn...",
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            filled: false,
            hintStyle: TextStyle(color: Colors.grey.shade500),
            contentPadding: EdgeInsets.zero,
          ),
          style: const TextStyle(fontSize: 16),
          onChanged: (val) {
            recipeProvider.searchRecipes(val);
            setState(() => _hasSearched = val.isNotEmpty);
          },
        ),
        actions: [
          if (_searchController.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear, size: 20),
              onPressed: () {
                _searchController.clear();
                recipeProvider.searchRecipes("");
                setState(() {
                  _hasSearched = false;
                  _selectedCategory = null;
                });
              },
            ),
        ],
      ),
      body: Column(
        children: [
          // ===== CATEGORY FILTER CHIPS =====
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                // "Tất cả" chip
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: const Text("Tất cả"),
                    selected: _selectedCategory == null,
                    selectedColor: const Color(0xFF2E7D32),
                    labelStyle: TextStyle(
                      color: _selectedCategory == null
                          ? Colors.white
                          : (isDark ? Colors.white : Colors.black87),
                      fontWeight: _selectedCategory == null ? FontWeight.w600 : FontWeight.normal,
                    ),
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                ),
                ..._categories.map((cat) {
                  final isSelected = _selectedCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: isSelected,
                      selectedColor: const Color(0xFF2E7D32),
                      labelStyle: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : (isDark ? Colors.white : Colors.black87),
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                      onSelected: (_) => setState(() => _selectedCategory = isSelected ? null : cat),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 4),

          // ===== CONTENT =====
          Expanded(
            child: !_hasSearched
                ? _buildInitialContent(context, isDark)
                : results.isEmpty
                    ? _buildNoResults(context)
                    : _buildSearchResults(context, results, isDark),
          ),
        ],
      ),
    );
  }

  // ===== TRANG KHỞI ĐỘNG (chưa tìm kiếm) =====
  Widget _buildInitialContent(BuildContext context, bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),

          // --- Tìm kiếm phổ biến ---
          Row(
            children: [
              Icon(Icons.trending_up, size: 20, color: Colors.orange.shade600),
              const SizedBox(width: 8),
              const Text(
                "Đang tìm nhiều",
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...(_trendingSearches.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: InkWell(
                onTap: () => _searchFor(item['keyword']),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF2C2C2C) : Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.trending_up, size: 18, color: Colors.orange.shade500),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          item['keyword'],
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade50,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          item['count'],
                          style: TextStyle(
                            color: Colors.orange.shade700,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          })),

          const SizedBox(height: 20),

          // --- Món ăn được yêu thích ---
          Row(
            children: [
              Icon(Icons.favorite, size: 20, color: Colors.red.shade400),
              const SizedBox(width: 8),
              const Text(
                "Món hay được tìm",
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.0,
            ),
            itemCount: _popularDishes.length,
            itemBuilder: (ctx, i) {
              final dish = _popularDishes[i];
              return InkWell(
                onTap: () => _searchFor(dish['name']),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(dish['emoji'], style: const TextStyle(fontSize: 28)),
                      const SizedBox(height: 6),
                      Text(
                        dish['name'],
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        dish['category'],
                        style: TextStyle(color: Colors.grey.shade500, fontSize: 10),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ===== KHÔNG TÌM THẤY =====
  Widget _buildNoResults(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.no_food_outlined, size: 60, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Text(
            "Không tìm thấy món ăn",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade500,
            ),
          ),
          const SizedBox(height: 6),
          Text("Thử từ khóa hoặc danh mục khác nhé!",
            style: TextStyle(color: Colors.grey.shade400),
          ),
        ],
      ),
    );
  }

  // ===== CÓ KẾT QUẢ =====
  Widget _buildSearchResults(BuildContext context, List results, bool isDark) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: results.length,
      itemBuilder: (ctx, i) {
        final item = results[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailScreen(recipe: item)),
            ),
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200,
                ),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: (item.imagePath != null && File(item.imagePath!).existsSync())
                        ? Image.file(File(item.imagePath!), width: 56, height: 56, fit: BoxFit.cover)
                        : Container(
                            width: 56, height: 56,
                            color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
                            child: Icon(Icons.fastfood, color: Colors.grey.shade400, size: 24),
                          ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                        ),
                        const SizedBox(height: 4),
                        Row(children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2E7D32).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              item.category,
                              style: const TextStyle(
                                color: Color(0xFF2E7D32),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(Icons.timer_outlined, size: 13, color: Colors.grey.shade500),
                          const SizedBox(width: 3),
                          Text("${item.cookingTime} phút",
                            style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                          ),
                        ]),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey.shade400),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}