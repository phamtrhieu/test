import 'package:flutter/material.dart';
import 'package:foodapp/views/screens/main_screen.dart';
import 'package:provider/provider.dart';
import 'providers/recipe_provider.dart';
import 'providers/auth_provider.dart';
import 'views/screens/login_screen.dart';

void main() async {
  // Đảm bảo các dịch vụ hệ thống (như SharedPreferences) được khởi tạo trước khi runApp
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RecipeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Sử dụng Consumer để lấy dữ liệu từ AuthProvider
    return Consumer<AuthProvider>(
      builder: (context, auth, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: auth.isDarkMode ? ThemeMode.dark : ThemeMode.light, // Hết lỗi 'auth'
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.green,
            brightness: Brightness.light,
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.green,
            brightness: Brightness.dark,
          ),
          home: auth.isLoggedIn ? const MainScreen() : const LoginScreen(),
        );
      },
    );
  }
}