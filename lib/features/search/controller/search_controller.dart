import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:music_app/features/home/model/music_model.dart';
import 'package:music_app/features/search/repository/search_repository.dart';

class SearchPageController extends GetxController {
  final SearchRepository _repository;
  SearchPageController(this._repository);

  final searchController = TextEditingController();
  final searchResults = <MusicModel>[].obs;
  final isLoading = false.obs;
  final hasSearched = false.obs;

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void searchMusic() async {
    final query = searchController.text.trim();
    if (query.isEmpty) {
      searchResults.clear();
      hasSearched.value = false;
      return;
    }
    try {
      isLoading.value = true;
      hasSearched.value = true;
      final results = await _repository.searchMusic(query);
      searchResults.assignAll(results);
    } catch (e) {
      Get.snackbar("Error", "Failed to search for music: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  void clearSearch() {
    searchController.clear();
    searchResults.clear();
    hasSearched.value = false;
  }
}
