import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/features/favorites/controller/favorites_controller.dart';
import 'package:music_app/features/home/model/music_model.dart';

class FavoritesPage extends GetView<FavoritesController> {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: Obx(() {
        if (controller.favoriteSongs.isEmpty) {
          return const Center(
            child: Text(
              'You haven\'t added any favorites yet.',
              style: TextStyle(fontSize: 16),
            ),
          );
        }
        return ListView.builder(
          itemCount: controller.favoriteSongs.length,
          itemBuilder: (context, index) {
            final MusicModel music = controller.favoriteSongs[index];
            return ListTile(
              leading: Image.asset(
                music.albumArtUrl,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.music_note),
              ),
              title: Text(music.title),
              subtitle: Text(music.artist),
              onTap: () => controller.playFavorite(music),
            );
          },
        );
      }),
    );
  }
}
