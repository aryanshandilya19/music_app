import 'package:get/get.dart';
import 'package:music_app/features/search/controller/search_controller.dart';
import 'package:music_app/features/search/repository/search_repository.dart';

class SearchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SearchRepository());
    Get.lazyPut(() => SearchPageController(Get.find()));
  }
}
