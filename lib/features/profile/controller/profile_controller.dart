import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:music_app/features/player/controller/player_controller.dart';
import 'package:music_app/routes/app_pages.dart';

class ProfileController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get userEmail => _auth.currentUser?.email ?? "No Email";
  String get userName => _auth.currentUser?.displayName ?? "Anonymous";

  void logout() async {
    final playerController = Get.find<PlayerController>();
    await playerController.audioPlayer.stop();
    playerController.isMiniPlayerVisible.value = false;
    playerController.currentSong.value = null;

    await _auth.signOut();
    Get.offAllNamed(Routes.LOGIN);
  }
}
