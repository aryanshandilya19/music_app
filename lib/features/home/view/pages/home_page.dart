import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/features/home/controller/home_controller.dart';
import 'package:music_app/routes/app_pages.dart';
import 'package:music_app/features/player/controller/player_controller.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final playerController = Get.find<PlayerController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => Get.toNamed(Routes.FAVORITES),
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Get.toNamed(Routes.SEARCH),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: controller.logout,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.musicList.isEmpty) {
          return const Center(child: Text('No music found.'));
        }
        return ListView.builder(
          itemCount: controller.musicList.length,
          itemBuilder: (context, index) {
            final music = controller.musicList[index];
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
              onTap: () => playerController.playSong(music),
            );
          },
        );
      }),
    );
  }
}
