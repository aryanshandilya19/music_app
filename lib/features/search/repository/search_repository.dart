import 'package:music_app/features/home/model/music_model.dart';
import 'package:music_app/features/home/repository/music_repository.dart'
    show localMusicDatabase;

class SearchRepository {
  Future<List<MusicModel>> searchMusic(String query) async {
    try {
      if (query.isEmpty) return [];
      final normalizedQuery = query.toLowerCase();
      final results = localMusicDatabase.where((song) {
        final titleMatch = song.title.toLowerCase().contains(normalizedQuery);
        final artistMatch = song.artist.toLowerCase().contains(normalizedQuery);
        return titleMatch || artistMatch;
      }).toList();
      await Future.delayed(const Duration(milliseconds: 300));
      return results;
    } catch (e) {
      return [];
    }
  }
}
