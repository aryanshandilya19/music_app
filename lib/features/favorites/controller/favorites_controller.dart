import 'package:get/get.dart';
import 'package:music_app/features/home/model/music_model.dart';
import 'package:music_app/features/home/repository/music_repository.dart';
import 'package:music_app/features/player/controller/player_controller.dart';

class FavoritesController extends GetxController {
  final PlayerController _playerController = Get.find<PlayerController>();
  final favoriteSongs = <MusicModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _playerController.favoriteSongIds.listen((Set<String> favoriteIds) {
      _loadFavoriteSongs(favoriteIds);
    });
    _loadFavoriteSongs(_playerController.favoriteSongIds);
  }

  void _loadFavoriteSongs(Set<String> favoriteIds) {
    favoriteSongs.clear();
    for (String id in favoriteIds) {
      final song = localMusicDatabase.firstWhereOrNull((song) => song.id == id);
      if (song != null) {
        favoriteSongs.add(song);
      }
    }
  }

  void playFavorite(MusicModel song) {
    _playerController.playSong(song);
  }
}
