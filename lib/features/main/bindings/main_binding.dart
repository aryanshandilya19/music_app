import 'package:get/get.dart';
import 'package:music_app/features/favorites/controller/favorites_controller.dart';
import 'package:music_app/features/home/controller/home_controller.dart';
import 'package:music_app/features/home/repository/music_repository.dart';
import 'package:music_app/features/main/controller/main_controller.dart';
import 'package:music_app/features/profile/controller/profile_controller.dart';
import 'package:music_app/features/search/controller/search_controller.dart';
import 'package:music_app/features/search/repository/search_repository.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainController());

    // Lazy load dependencies for tabs
    Get.lazyPut<MusicRepository>(() => MusicRepository());
    Get.lazyPut<HomeController>(() => HomeController(Get.find()));

    Get.lazyPut<SearchRepository>(() => SearchRepository());
    Get.lazyPut<SearchPageController>(() => SearchPageController(Get.find()));

    Get.lazyPut<FavoritesController>(() => FavoritesController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
