import 'package:get/get.dart';
import 'package:music_app/features/player/controller/player_controller.dart';

class PlayerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PlayerController());
  }
}
