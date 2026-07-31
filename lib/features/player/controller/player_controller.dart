import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:music_app/features/home/model/music_model.dart';
import 'package:rxdart/rxdart.dart' as rx;
import 'package:music_app/features/home/repository/music_repository.dart'
    show localMusicDatabase;

class PositionData {
  final Duration position;
  final Duration bufferedPosition;
  final Duration duration;
  PositionData(this.position, this.bufferedPosition, this.duration);
}

class PlayerController extends GetxController {
  final audioPlayer = AudioPlayer();
  final currentSong = Rx<MusicModel?>(null);
  final isPlaying = false.obs;
  final isMiniPlayerVisible = false.obs;
  final favoriteSongIds = <String>{}.obs;

  Stream<PositionData> get positionDataStream =>
      rx.Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
        audioPlayer.positionStream,
        audioPlayer.bufferedPositionStream,
        audioPlayer.durationStream,
        (position, bufferedPosition, duration) =>
            PositionData(position, bufferedPosition, duration ?? Duration.zero),
      );

  @override
  void onInit() {
    super.onInit();
    audioPlayer.playingStream.listen((playing) {
      isPlaying.value = playing;
    });
    audioPlayer.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        playNextSong();
      }
    });
  }

  @override
  void onClose() {
    audioPlayer.dispose();
    super.onClose();
  }

  Future<void> playSong(MusicModel song) async {
    try {
      if (currentSong.value?.id == song.id) {
        if (isPlaying.value) {
          pause();
        } else {
          play();
        }
        return;
      }
      currentSong.value = song;
      await audioPlayer.setAsset(song.songUrl);
      isMiniPlayerVisible.value = true;
      play();
    } catch (e) {
      Get.snackbar("Error playing song", "Could not play the selected song.");
      isMiniPlayerVisible.value = false;
      currentSong.value = null;
    }
  }

  void play() => audioPlayer.play();
  void pause() => audioPlayer.pause();
  void seek(Duration position) => audioPlayer.seek(position);

  void toggleFavorite() {
    if (currentSong.value == null) return;
    final songId = currentSong.value!.id;
    if (favoriteSongIds.contains(songId)) {
      favoriteSongIds.remove(songId);
    } else {
      favoriteSongIds.add(songId);
    }
    favoriteSongIds.refresh();
  }

  void playNextSong() {
    if (currentSong.value == null || localMusicDatabase.isEmpty) return;
    final currentIndex = localMusicDatabase.indexWhere(
      (song) => song.id == currentSong.value!.id,
    );
    if (currentIndex == -1) return;
    int nextIndex = (currentIndex + 1) % localMusicDatabase.length;
    playSong(localMusicDatabase[nextIndex]);
  }

  void playPreviousSong() {
    if (currentSong.value == null || localMusicDatabase.isEmpty) return;
    final currentIndex = localMusicDatabase.indexWhere(
      (song) => song.id == currentSong.value!.id,
    );
    if (currentIndex == -1) return;
    int prevIndex =
        (currentIndex - 1 + localMusicDatabase.length) %
        localMusicDatabase.length;
    playSong(localMusicDatabase[prevIndex]);
  }
}
