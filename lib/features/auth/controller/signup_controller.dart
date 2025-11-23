import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/features/auth/repository/auth_repository.dart';
import 'package:music_app/routes/app_pages.dart';

class SignupController extends GetxController {
  final AuthRepository _authRepository = Get.find();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void signup() async {
    isLoading.value = true;
    try {
      final user = await _authRepository.createUserWithEmailAndPassword(
        nameController.text.trim(),
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      if (user != null) {
        Get.offAllNamed(Routes.MAIN); // Navigate to Main Shell
      }
    } catch (e) {
      Get.snackbar(
        'Signup Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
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
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
