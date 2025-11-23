import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:music_app/features/auth/repository/auth_repository.dart';
import 'package:music_app/routes/app_pages.dart';

class LoginController extends GetxController {
  final AuthRepository _authRepository = Get.find();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void login() async {
    isLoading.value = true;
    try {
      final user = await _authRepository.signInWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      if (user != null) {
        Get.offAllNamed(Routes.MAIN); // Navigate to Main Shell
      }
    } catch (e) {
      Get.snackbar(
        'Login Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void signInWithGoogle() async {
    isLoading.value = true;
    try {
      final user = await _authRepository.signInWithGoogle();
      if (user != null) {
        Get.offAllNamed(Routes.MAIN); // Navigate to Main Shell
      }
    } catch (e) {
      Get.snackbar(
        'Google Sign-In Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
