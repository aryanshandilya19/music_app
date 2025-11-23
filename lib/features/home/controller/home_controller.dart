import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_app/features/home/model/music_model.dart';
import 'package:music_app/features/home/repository/music_repository.dart';
import 'package:music_app/routes/app_pages.dart';

class HomeController extends GetxController {
  final MusicRepository _repository;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  HomeController(this._repository);

  final musicList = <MusicModel>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMusic();
  }

  void fetchMusic() async {
    try {
      isLoading.value = true;
      final music = await _repository.getMusic();
      musicList.assignAll(music);
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch music: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  void logout() async {
    await _auth.signOut();
    Get.offAllNamed(Routes.LOGIN);
  }
}
