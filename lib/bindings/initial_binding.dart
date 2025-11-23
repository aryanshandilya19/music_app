import 'package:get/get.dart';
import 'package:music_app/features/auth/repository/auth_repository.dart';
import 'package:music_app/features/player/controller/player_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Global dependencies
    Get.put<AuthRepository>(AuthRepository(), permanent: true);
    Get.put<PlayerController>(PlayerController(), permanent: true);
  }
}
