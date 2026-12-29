
import 'package:borno_student_application/features/courses/data/course_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/network/api_client.dart';
import 'core/storage/token_storage.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/presentation/controllers/auth_controllers.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/courses/presentation/controllers/course_controller.dart';
import 'features/lessons/data/lesson_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final tokenStorage = TokenStorage();
  final apiClient = ApiClient(tokenStorage);

  final authRepository = AuthRepository(
    apiClient,
    tokenStorage,
  );

  final courseRepository = CourseRepository(apiClient);

  final lessonRepository = LessonRepository(apiClient);

  Get.put<LessonRepository>(lessonRepository);
  Get.put<TokenStorage>(tokenStorage);
  Get.put<ApiClient>(apiClient);
  Get.put<AuthRepository>(authRepository);
  Get.put<AuthController>(
    AuthController(authRepository),
  );
  Get.put<CourseRepository>(courseRepository);
  Get.put<CourseController>(
    CourseController(courseRepository),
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
