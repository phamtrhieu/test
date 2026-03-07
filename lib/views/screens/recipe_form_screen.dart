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

  final List<String> _categories = ['Món chính', 'Món khai vị', 'Tráng miệng', 'Đồ uống'];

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
    return Scaffold(
      appBar: AppBar(title: Text(widget.recipe == null ? 'Thêm món mới' : 'Sửa món ăn')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!),),
                  child: _imagePath != null && File(_imagePath!).existsSync()
                    ? ClipRRect (
                      borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            File(_imagePath!), // Sửa từ _image! thành File(_imagePath!)
                            fit: BoxFit.contain, // Đổi sang contain để không bị mất góc ảnh
                          ),
                    )
                    : const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_a_photo, size: 50, color: Colors.grey),
                        SizedBox(height: 8),
                        Text('Nhấn để chọn ảnh món ăn', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Tên món ăn'),
                validator: (v) => v!.isEmpty ? 'Không được để trống' : null,
              ),
              TextFormField(
                controller: _timeController,
                decoration: const InputDecoration(labelText: 'Thời gian (phút)'),
                keyboardType: TextInputType.number,
                validator: (v) => int.tryParse(v ?? '') == null ? 'Nhập số hợp lệ' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descController,
                maxLines: 3, // Cho phép nhập nhiều dòng
                decoration: const InputDecoration(
                  labelText: 'Mô tả công thức',
                  hintText: 'Nhập cách chế biến...',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? 'Vui lòng nhập mô tả' : null,
              ),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (val) => setState(() => _selectedCategory = val),
                decoration: const InputDecoration(labelText: 'Phân loại'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Lấy ID của người dùng hiện tại từ AuthProvider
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
                      userId: widget.recipe?.userId ?? currentUserId, // Dùng userId cũ nếu là Sửa, dùng ID hiện tại nếu là Thêm mới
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
                },
                child: const Text('Lưu'),
              )
            ],
          ),
        ),
      ),
    );
  }
}