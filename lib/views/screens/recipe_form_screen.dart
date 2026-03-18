import 'dart:io';
import 'package:flutter/material.dart';
import 'package:foodapp/providers/auth_provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../models/recipe_model.dart';
import '../../providers/recipe_provider.dart';

class RecipeFormScreen extends StatefulWidget {
  final Recipe? recipe;
  const RecipeFormScreen({super.key, this.recipe});

  @override
  State<RecipeFormScreen> createState() => _RecipeFormScreenState();
}

class _RecipeFormScreenState extends State<RecipeFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late TextEditingController _timeController;
  String? _selectedCategory;
  String? _imagePath;

  final List<String> _categories = [
    'Món chính', 'Món khai vị', 'Món xào', 'Món chiên',
    'Món nướng', 'Món hấp', 'Lẩu', 'Salad',
    'Tráng miệng', 'Bánh kem', 'Đồ uống', 'Khác',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.recipe?.title ?? '');
    _descController = TextEditingController(text: widget.recipe?.description ?? '');
    _timeController = TextEditingController(text: widget.recipe?.cookingTime.toString() ?? '');
    _selectedCategory = widget.recipe?.category;
    _imagePath = widget.recipe?.imagePath;
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _imagePath = pickedFile.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.recipe == null ? 'Thêm món mới' : 'Sửa món ăn'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // ===== IMAGE PICKER =====
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF2C2C2C) : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark ? Colors.white.withOpacity(0.08) : Colors.grey.shade300,
                      width: 1.5,
                    ),
                  ),
                  child: _imagePath != null && File(_imagePath!).existsSync()
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.file(File(_imagePath!), fit: BoxFit.cover),
                              // Overlay hint to change
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                      colors: [
                                        Colors.black.withOpacity(0.6),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.camera_alt_outlined, color: Colors.white, size: 16),
                                      SizedBox(width: 6),
                                      Text(
                                        "Bấm để đổi ảnh",
                                        style: TextStyle(color: Colors.white, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xFF2E7D32).withOpacity(0.08),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.add_a_photo_outlined,
                                size: 36,
                                color: Colors.grey.shade500,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Nhấn để chọn ảnh món ăn',
                              style: TextStyle(
                                color: Colors.grey.shade500,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Hỗ trợ JPG, PNG',
                              style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 20),

              // ===== TÊN MÓN ĂN =====
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Tên món ăn',
                  prefixIcon: Icon(Icons.restaurant_outlined),
                ),
                validator: (v) => v!.isEmpty ? 'Không được để trống' : null,
              ),
              const SizedBox(height: 14),

              // ===== THỜI GIAN =====
              TextFormField(
                controller: _timeController,
                decoration: const InputDecoration(
                  labelText: 'Thời gian nấu (phút)',
                  prefixIcon: Icon(Icons.timer_outlined),
                ),
                keyboardType: TextInputType.number,
                validator: (v) => int.tryParse(v ?? '') == null ? 'Nhập số hợp lệ' : null,
              ),
              const SizedBox(height: 14),

              // ===== MÔ TẢ =====
              TextFormField(
                controller: _descController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Mô tả / Công thức',
                  hintText: 'Nhập cách chế biến...',
                  prefixIcon: Padding(
                    padding: EdgeInsets.only(bottom: 60),
                    child: Icon(Icons.description_outlined),
                  ),
                  alignLabelWithHint: true,
                ),
                validator: (v) => v!.isEmpty ? 'Vui lòng nhập mô tả' : null,
              ),
              const SizedBox(height: 14),

              // ===== PHÂN LOẠI =====
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                items: _categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedCategory = val),
                decoration: const InputDecoration(
                  labelText: 'Phân loại',
                  prefixIcon: Icon(Icons.category_outlined),
                ),
              ),
              const SizedBox(height: 28),

              // ===== NÚT LƯU =====
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _handleSave,
                  icon: Icon(widget.recipe == null ? Icons.add_rounded : Icons.save_outlined),
                  label: Text(
                    widget.recipe == null ? 'THÊM MÓN ĂN' : 'CẬP NHẬT',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      final authProvider = context.read<AuthProvider>();
      final currentUserId = authProvider.currentUserId;

      if (currentUserId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Lỗi: Không tìm thấy ID người dùng!")),
        );
        return;
      }

      final r = Recipe(
        id: widget.recipe?.id,
        userId: widget.recipe?.userId ?? currentUserId,
        title: _titleController.text,
        description: _descController.text,
        category: _selectedCategory ?? 'Khác',
        cookingTime: int.parse(_timeController.text),
        imagePath: _imagePath,
      );

      if (widget.recipe == null) {
        context.read<RecipeProvider>().addRecipe(r);
      } else {
        context.read<RecipeProvider>().updateRecipe(r);
      }
      Navigator.pop(context);
    }
  }
}