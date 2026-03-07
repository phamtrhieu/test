import 'dart:io';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/recipe_provider.dart';
import 'detail_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // --- PHẦN THÊM MỚI TRONG STATE ---
late PageController _pageController;
int _currentPage = 0;
Timer? _timer;

final List<String> bannerImages = [
  'assets/banners/banner1.jpg',
  'assets/banners/banner2.jpg',
  'assets/banners/banner3.jpg',
];

@override
void initState() {
  super.initState();
  // CHỈNH SỬA: viewportFraction = 1.0 để ảnh lấp đầy 1 khung duy nhất
  _pageController = PageController(initialPage: 0, viewportFraction: 1.0);

  // Tự động chuyển ảnh mỗi 3 giây
  _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
    if (_currentPage < bannerImages.length - 1) {
      _currentPage++;
    } else {
      _currentPage = 0;
    }

    if (_pageController.hasClients) {
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 1000), // Lướt chậm cho mượt (1 giây)
        curve: Curves.fastOutSlowIn, 
      );
    }
  });
}

@override
void dispose() {
  _timer?.cancel();
  _pageController.dispose();
  super.dispose();
}

  @override
  Widget build(BuildContext context) {
    final recipeProvider = context.watch<RecipeProvider>();
    final recipes = recipeProvider.filteredRecipes;
    // Lấy 3 món mới nhất làm "Nổi bật"
    final featuredRecipes = recipes.take(3).toList();
    // Các món còn lại
    final blogRecipes = recipes.skip(3).toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 1. Thanh AppBar kiểu lướt
          const SliverAppBar(
            floating: true,
            title: Text("Blogger Foodie", style: TextStyle(fontWeight: FontWeight.bold)),
            centerTitle: true,
          ),

          // Thanh tìm kiếm
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: InkWell (
                onTap: () {
                  // Chuyển sang màn hình tìm kiếm riêng biệt
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen()));
                },
                child: Container (
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row (
                    children: [
                      const Icon(Icons.search, color: Colors.grey),
                      const SizedBox(width: 10),
                      Text('Tìm kiếm công thức...',
                      style: TextStyle(color: Colors.grey[600])),
                    ],
                  ),
                ),
              ),
              // child: TextField(
              //   // Kết nối logic tìm kiếm với Provider
              //   onChanged: (val) => recipeProvider.searchRecipes(val),
              //   decoration: InputDecoration(
              //     hintText: 'Tìm kiếm món ăn...',
              //     prefixIcon: const Icon(Icons.search),
              //     filled: true,
              //     fillColor: Theme.of(context).cardColor,
              //     border: OutlineInputBorder(
              //       borderRadius: BorderRadius.circular(15),
              //       borderSide: BorderSide.none, // Thanh tìm kiếm phẳng
              //     ),
              //     contentPadding: const EdgeInsets.symmetric(vertical: 0),
              //   ),
              // ),
            ),
          ),

          // 2. Nội dung chính
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- PHẦN 1: SLIDER BANNER CỐ ĐỊNH (MỚI THÊM) ---
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text("Khám phá hôm nay", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ),
                // --- KHUNG SLIDER DUY NHẤT ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0), // Tạo khoảng cách với mép màn hình
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20), // Bo góc khung lớn
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20), // Đảm bảo ảnh bên trong cũng bị bo góc
                      child: PageView.builder(
                        controller: _pageController,
                        onPageChanged: (index) {
                          setState (() {
                            _currentPage = index; // Dấu chấm chuyển màu
                          });
                        },
                        itemCount: bannerImages.length,
                        itemBuilder: (context, index) {
                          return Image.asset(
                            bannerImages[index],
                            fit: BoxFit.cover, // Ảnh luôn lấp đầy khung
                            width: double.infinity,
                          );
                        },
                      ),
                    ),
                  ),
                ),
                // Các chấm tròn biểu thị số lượng hình ảnh
                const SizedBox(height: 8), // Khoảng cách nhỏ giữa ảnh và dấu chấm
                Row(
                  mainAxisAlignment: MainAxisAlignment.center, // Căn giữa các dấu chấm
                  children: List.generate(
                    bannerImages.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4), // Khoảng cách giữa các chấm
                      width: 8,  // Độ rộng
                      height: 8, // Độ cao 
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        // LOGIC MÀU SẮC: Đen mờ nếu là trang hiện tại, trong suốt (có viền) nếu là trang khác
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(
                            _currentPage == index ? 0.5 : 0.1, // Hiện tại: mờ vừa, còn lại: mờ nhạt
                          ),
                        border: Border.all(color: Colors.black12, width: 0.5), // Viền cực mảnh để vẫn thấy chấm
                      ),
                    ),
                  ),
                ),
                // --- PHẦN 2: MÓN ĂN NỔI BẬT (TỪ DATABASE) ---
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text("Món ăn nổi bật", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ),
                if (featuredRecipes.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text("Chưa có món ăn nổi bật nào."),
                  )
                else
                  SizedBox(
                    height: 250,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: featuredRecipes.length,
                      itemBuilder: (ctx, i) => _buildFeaturedCard(context, featuredRecipes[i]),
                    ),
                  ),

                // --- PHẦN 3: TIÊU ĐỀ CHO DANH SÁCH BLOG ---
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text("Bài viết mới nhất", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),

          // 3. Phần danh sách Blog vuốt dọc
          blogRecipes.isEmpty && featuredRecipes.isEmpty
              ? const SliverToBoxAdapter(
                  child: Center(child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Text("Kho dữ liệu trống."),
                  )),
                )
              : SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (ctx, i) => _buildBlogItem(context, blogRecipes[i]),
                    childCount: blogRecipes.length,
                  ),
                ),
        ],
      ),
    );
  }

  // Widget thẻ nổi bật (Vuốt ngang)
  Widget _buildFeaturedCard(BuildContext context, recipe) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(recipe: recipe))),
      child: Container(
        width: 300,
        margin: const EdgeInsets.only(left: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: Colors.black, blurRadius: 10, offset: const Offset(0, 5))
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            children: [
              // Ảnh nền
              Positioned.fill(
                child: recipe.imagePath != null && File(recipe.imagePath!).existsSync()
                    ? Image.file(File(recipe.imagePath!), fit: BoxFit.cover)
                    : Container(color: Colors.grey[300], child: const Icon(Icons.fastfood, size: 50)),
              ),
              // Lớp phủ Gradient để đọc chữ rõ hơn
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [Colors.black, Colors.transparent], //Colors.black.withOpacity(0.8)
                    ),
                  ),
                ),
              ),
              // Thông tin món ăn
              Positioned(
                bottom: 12,
                left: 12,
                right: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(recipe.title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("${recipe.cookingTime} phút • ${recipe.category}", style: const TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget bài viết blog (Dòng thời gian dọc)
  Widget _buildBlogItem(BuildContext context, recipe) {
    return InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(recipe: recipe))),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: (recipe.imagePath != null && File(recipe.imagePath!).existsSync())
                  ? AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.file(
                        File(recipe.imagePath!),
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    )
                  : Container(
                      height: 200, 
                      width: double.infinity, 
                      color: Colors.grey[300], 
                      child: const Icon(Icons.image, size: 50)
                    ),
            ),
            const SizedBox(height: 12),
            Text(recipe.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(
              recipe.description ?? "", 
              maxLines: 2, 
              overflow: TextOverflow.ellipsis, 
              style: TextStyle(color: Colors.grey[600], fontSize: 14)
            ),
            const SizedBox(height: 8),
            const Divider(),
          ],
        ),
      ),
    );
  }
}