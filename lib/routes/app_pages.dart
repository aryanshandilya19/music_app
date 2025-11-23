import 'package:get/get.dart';
import 'package:music_app/features/auth/bindings/login_binding.dart';
import 'package:music_app/features/auth/bindings/signup_binding.dart';
import 'package:music_app/features/auth/view/pages/login_page.dart';
import 'package:music_app/features/auth/view/pages/signup_page.dart';
import 'package:music_app/features/home/bindings/home_binding.dart';
import 'package:music_app/features/home/view/pages/home_page.dart';
import 'package:music_app/features/main/bindings/main_binding.dart';
import 'package:music_app/features/main/view/pages/main_page.dart';
import 'package:music_app/features/search/bindings/search_binding.dart';
import 'package:music_app/features/search/view/pages/search_page.dart';
import 'package:music_app/features/player/bindings/player_binding.dart';
import 'package:music_app/features/player/view/pages/player_page.dart';
import 'package:music_app/features/favorites/bindings/favorites_binding.dart';
import 'package:music_app/features/favorites/view/pages/favorites_page.dart';

part 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.LOGIN;

  static final routes = [
    GetPage(
      name: Routes.SIGNUP,
      page: () => const SignupPage(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginPage(),
      binding: LoginBinding(),
    ),
    // Main Shell Route
    GetPage(
      name: Routes.MAIN,
      page: () => const MainPage(),
      binding: MainBinding(),
    ),
    // Individual pages if accessed directly (optional)
    GetPage(
      name: Routes.HOME,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.SEARCH,
      page: () => const SearchPage(),
      binding: SearchBinding(),
    ),
    GetPage(
      name: Routes.PLAYER,
      page: () => const PlayerPage(),
      binding: PlayerBinding(),
    ),
    GetPage(
      name: Routes.FAVORITES,
      page: () => const FavoritesPage(),
      binding: FavoritesBinding(),
    ),
  ];
}
