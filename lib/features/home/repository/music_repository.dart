import 'package:music_app/features/home/model/music_model.dart';

final List<MusicModel> localMusicDatabase = [
  MusicModel(
    id: '1',
    title: 'Forest Lullaby',
    artist: 'Lesfm',
    albumArtUrl: 'assets/images/art1.png',
    songUrl: 'assets/music/song1.mp3',
  ),
  MusicModel(
    id: '2',
    title: 'Sunset Vibes',
    artist: 'Nall',
    albumArtUrl: 'assets/images/art2.jpg',
    songUrl: 'assets/music/song2.mp3',
  ),
  MusicModel(
    id: '3',
    title: 'Ocean Breeze',
    artist: 'Lesfm',
    albumArtUrl: 'assets/images/art1.png',
    songUrl: 'assets/music/song3.mp3',
  ),
];

class MusicRepository {
  Future<List<MusicModel>> getMusic() async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      return localMusicDatabase;
    } catch (e) {
      print("Error fetching music: $e");
      return [];
    }
  }
}
