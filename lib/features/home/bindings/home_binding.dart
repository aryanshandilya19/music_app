import 'package:get/get.dart';
import 'package:music_app/features/home/controller/home_controller.dart';
import 'package:music_app/features/home/repository/music_repository.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MusicRepository>(() => MusicRepository());
    Get.lazyPut<HomeController>(() => HomeController(Get.find()));
  }
}
