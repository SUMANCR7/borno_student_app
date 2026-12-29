
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/network/api_client.dart';
import 'core/storage/token_storage.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/presentation/controllers/auth_controllers.dart';
import 'features/auth/presentation/screens/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(ApiClient());
  Get.put(TokenStorage());

  Get.put(
    AuthRepository(
      Get.find<ApiClient>(),
      Get.find<TokenStorage>(),
    ),
  );

  Get.put(
    AuthController(
      Get.find<AuthRepository>(),
    ),
  );

  runApp(const BornoStudentApp());
}

class BornoStudentApp extends StatelessWidget {
  const BornoStudentApp({super.key});

  @override
  Widget build(BuildContext context) {
    //GetX navigation & state management
    return GetMaterialApp(
      title: 'Borno Student',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF0F172A),
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
