import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/features/auth/view/widgets/custom_field.dart';
import 'package:music_app/features/player/controller/player_controller.dart';
import 'package:music_app/features/search/controller/search_controller.dart';

class SearchPage extends GetView<SearchPageController> {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final playerController = Get.find<PlayerController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomField(
              hintText: 'Search for songs...',
              controller: controller.searchController,
              onFieldSubmitted: (value) => controller.searchMusic(),
              suffixIcon: Obx(
                () => IconButton(
                  icon: Icon(
                    controller.searchResults.isEmpty &&
                            !controller.hasSearched.value
                        ? Icons.search
                        : Icons.clear,
                  ),
                  onPressed: () {
                    if (controller.searchResults.isNotEmpty ||
                        controller.hasSearched.value) {
                      controller.clearSearch();
                    } else {
                      controller.searchMusic();
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!controller.hasSearched.value) {
                  return const Center(child: Text('Type to search for music.'));
                }
                if (controller.searchResults.isEmpty) {
                  return const Center(child: Text('No results found.'));
                }
                return ListView.builder(
                  itemCount: controller.searchResults.length,
                  itemBuilder: (context, index) {
                    final music = controller.searchResults[index];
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
            ),
          ],
        ),
      ),
    );
  }
}
