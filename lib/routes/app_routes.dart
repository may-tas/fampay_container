part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const home = _Paths.home;
  static const contextualCards = _Paths.contextualCards;
}

abstract class _Paths {
  _Paths._();

  static const home = '/home';
  static const contextualCards = '/contextual_cards';
}
