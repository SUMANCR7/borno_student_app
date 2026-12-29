// Create Authority Controller


import 'package:borno_student_application/features/courses/presentation/screens/home_screen.dart';
import 'package:get/get.dart';

import '../../data/auth_repository.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository;

  AuthController(this._authRepository);

  final RxBool isLoading = false.obs;

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;

      final user = await _authRepository.login(
        email: email.trim(),
        password: password,
      );

      Get.snackbar(
        'Login Successful',
        'Welcome ${user.name}!',
        snackPosition: SnackPosition.BOTTOM,
      );

      Get.offAll(() => HomeScreen());

      return true;
    } catch (e) {
      final message = e.toString().replaceFirst('Exception: ', '');

      Get.snackbar(
        'Login Failed',
        message,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 4),
      );

      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
