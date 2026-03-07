class Recipe {
  final int? id;
  final int userId;
  final String title;
  final String description;
  final String? imagePath;
  final String category;
  final int cookingTime;

  Recipe({
    this.id,
    required this.userId,
    required this.title,
    required this.description,
    this.imagePath,
    required this.category,
    required this.cookingTime,
  });

  // Chuyển đối tượng sang Map để lưu SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'description': description,
      'imagePath': imagePath,
      'category': category,
      'cookingTime': cookingTime,
    };
  }

  // Chuyển Map từ SQLite về đối tượng Recipe
  factory Recipe.fromMap(Map<String, dynamic> map) {
    return Recipe(
      id: map['id'],
      userId: map['userId'] ?? 0,
      title: map['title'] ?? '',
      description: map['description'],
      imagePath: map['imagePath'],
      category: map['category'],
      cookingTime: map['cookingTime'],
    );
  }
}