import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/core/theme/app_palette.dart';
import 'package:music_app/features/player/controller/player_controller.dart';

class PlayerPage extends GetView<PlayerController> {
  const PlayerPage({super.key});

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: AppPalette.whiteColor,
          ),
          onPressed: () => Get.back(),
        ),
        title: const Text("Now Playing"),
        centerTitle: true,
        actions: [
          Obx(() {
            if (controller.currentSong.value == null) {
              return const SizedBox.shrink();
            }
            final isFavorite = controller.favoriteSongIds.contains(
              controller.currentSong.value!.id,
            );
            return IconButton(
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite
                    ? AppPalette.gradient2
                    : AppPalette.whiteColor,
              ),
              onPressed: controller.toggleFavorite,
            );
          }),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Obx(() {
          if (controller.currentSong.value == null) {
            return const Center(
              child: Text(
                "No Song Playing",
                style: TextStyle(color: AppPalette.whiteColor),
              ),
            );
          }
          final song = controller.currentSong.value!;
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15.0),
                child: Image.asset(
                  song.albumArtUrl,
                  width: Get.width * 0.75,
                  height: Get.width * 0.75,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: Get.width * 0.75,
                    height: Get.width * 0.75,
                    color: AppPalette.greyColor,
                    child: const Icon(
                      Icons.music_note,
                      size: 100,
                      color: AppPalette.whiteColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Text(
                song.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppPalette.whiteColor,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Text(
                song.artist,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppPalette.subtitleColor,
                  fontSize: 18,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 30),
              StreamBuilder<PositionData>(
                stream: controller.positionDataStream,
                builder: (context, snapshot) {
                  final positionData = snapshot.data;
                  final position = positionData?.position ?? Duration.zero;
                  final duration = positionData?.duration ?? Duration.zero;
                  return Column(
                    children: [
                      Slider(
                        min: 0.0,
                        max: duration.inSeconds.toDouble() + 1.0,
                        value: position.inSeconds.toDouble().clamp(
                          0.0,
                          duration.inSeconds.toDouble(),
                        ),
                        onChanged: (value) =>
                            controller.seek(Duration(seconds: value.toInt())),
                        activeColor: AppPalette.gradient2,
                        inactiveColor: AppPalette.greyColor,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _formatDuration(position),
                              style: const TextStyle(
                                color: AppPalette.whiteColor,
                              ),
                            ),
                            Text(
                              _formatDuration(duration),
                              style: const TextStyle(
                                color: AppPalette.whiteColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.skip_previous,
                      color: AppPalette.whiteColor,
                      size: 45,
                    ),
                    onPressed: controller.playPreviousSong,
                  ),
                  const SizedBox(width: 20),
                  Obx(
                    () => IconButton(
                      icon: Icon(
                        controller.isPlaying.value
                            ? Icons.pause_circle_filled
                            : Icons.play_circle_filled,
                        color: AppPalette.whiteColor,
                        size: 70,
                      ),
                      onPressed: () => controller.isPlaying.value
                          ? controller.pause()
                          : controller.play(),
                    ),
                  ),
                  const SizedBox(width: 20),
                  IconButton(
                    icon: const Icon(
                      Icons.skip_next,
                      color: AppPalette.whiteColor,
                      size: 45,
                    ),
                    onPressed: controller.playNextSong,
                  ),
                ],
              ),
            ],
          );
        }),
      ),
    );
  }
}
