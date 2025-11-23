import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/core/theme/app_palette.dart';
import 'package:music_app/features/favorites/view/pages/favorites_page.dart';
import 'package:music_app/features/home/view/pages/home_page.dart';
import 'package:music_app/features/main/controller/main_controller.dart';
import 'package:music_app/features/player/view/widgets/mini_player.dart';
import 'package:music_app/features/profile/view/pages/profile_page.dart';
import 'package:music_app/features/search/view/pages/search_page.dart';

class MainPage extends GetView<MainController> {
  const MainPage({super.key});

  final List<Widget> pages = const [
    HomePage(),
    SearchPage(),
    FavoritesPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(child: Obx(() => pages[controller.tabIndex.value])),
          const MiniPlayer(),
        ],
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.tabIndex.value,
          onTap: controller.changeTab,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppPalette.backgroundColor.withOpacity(0.95),
          selectedItemColor: AppPalette.gradient2,
          unselectedItemColor: AppPalette.greyColor,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search_outlined),
              activeIcon: Icon(Icons.search),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              activeIcon: Icon(Icons.favorite),
              label: 'Favorites',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
