import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/recipe_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('food_app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    // Bảng Món ăn
    await db.execute('''
      CREATE TABLE recipes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        title TEXT NOT NULL,
        description TEXT,
        imagePath TEXT, 
        category TEXT,
        cookingTime INTEGER
      )
    ''');
    // Bảng Người dùng (Điểm cộng)
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        password TEXT NOT NULL
      )
    ''');
  }

  // --- Nghiệp vụ CRUD Món ăn ---
  Future<int> create(Recipe recipe) async {
    final db = await instance.database;
    return await db.insert('recipes', recipe.toMap());

  }

  // Future<List<Recipe>> readAll() async {
  //   final db = await instance.database;
  //   final result = await db.query('recipes', orderBy: 'id DESC');
  //   return result.map((json) => Recipe.fromMap(json)).toList();
  // }
  // Sửa hàm readAll để lấy tất cả món ăn (hoặc theo User)
  Future<List<Map<String, dynamic>>> readAll() async {
    final db = await instance.database;
    return await db.query('recipes', orderBy: 'id DESC');
  }

  Future<int> update(Recipe recipe) async {
    final db = await instance.database;
    return await db.update('recipes', recipe.toMap(), where: 'id = ?', whereArgs: [recipe.id]);
  }

  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete('recipes', where: 'id = ?', whereArgs: [id]);
  }

  // --- Đăng ký/Đăng nhập tài khoản ---
  // Hàm kiểm tra đăng nhập (Trả về true nếu tìm thấy user khớp user/pass)
  Future<bool> login(String username, String password) async {
    final db = await instance.database;
    
    // Truy vấn bảng users với điều kiện username và password khớp
    final result = await db.query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [username, password],
    );

    // Nếu danh sách kết quả không rỗng nghĩa là đăng nhập đúng
    return result.isNotEmpty;
  }

  // Hàm đăng ký (Để đảm bảo bạn đã có hàm này)
  Future<int> register(String username, String password) async {
    final db = await instance.database;
    return await db.insert('users', {
      'username': username,
      'password': password,
    });
  }

  // Hàm getUser để phân quyền user
  Future<Map<String, dynamic>?> getUser(String user, String pass) async {
    final db = await instance.database;
    final res = await db.query('users', where: 'username = ? AND password = ?', whereArgs: [user, pass]);
    return res.isNotEmpty ? res.first : null;
  }
}