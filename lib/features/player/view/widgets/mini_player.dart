import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/core/theme/app_palette.dart';
import 'package:music_app/features/player/controller/player_controller.dart';
import 'package:music_app/routes/app_pages.dart';

class MiniPlayer extends GetView<PlayerController> {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (!controller.isMiniPlayerVisible.value ||
          controller.currentSong.value == null) {
        return const SizedBox.shrink();
      }
      final song = controller.currentSong.value!;
      return GestureDetector(
        onTap: () => Get.toNamed(Routes.PLAYER),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
          color: AppPalette.backgroundColor.withOpacity(0.95),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4.0),
                child: Image.asset(
                  song.albumArtUrl,
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.music_note, size: 40),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      song.title,
                      style: const TextStyle(
                        color: AppPalette.whiteColor,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      song.artist,
                      style: const TextStyle(
                        color: AppPalette.subtitleColor,
                        fontSize: 12,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Obx(() {
                final isFavorite = controller.favoriteSongIds.contains(
                  controller.currentSong.value?.id,
                );
                return IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite
                        ? AppPalette.gradient2
                        : AppPalette.whiteColor,
                    size: 28,
                  ),
                  onPressed: controller.toggleFavorite,
                );
              }),
              Obx(
                () => IconButton(
                  icon: Icon(
                    controller.isPlaying.value ? Icons.pause : Icons.play_arrow,
                    color: AppPalette.whiteColor,
                    size: 30,
                  ),
                  onPressed: () => controller.isPlaying.value
                      ? controller.pause()
                      : controller.play(),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
