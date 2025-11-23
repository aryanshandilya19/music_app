part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const SIGNUP = _Paths.SIGNUP;
  static const LOGIN = _Paths.LOGIN;
  static const MAIN = _Paths.MAIN; // Navigation Shell
  static const HOME = _Paths.HOME;
  static const SEARCH = _Paths.SEARCH;
  static const PLAYER = _Paths.PLAYER;
  static const FAVORITES = _Paths.FAVORITES;
}

abstract class _Paths {
  _Paths._();
  static const SIGNUP = '/signup';
  static const LOGIN = '/login';
  static const MAIN = '/main';
  static const HOME = '/home';
  static const SEARCH = '/search';
  static const PLAYER = '/player';
  static const FAVORITES = '/favorites';
}
