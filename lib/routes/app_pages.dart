import 'package:get/get_navigation/src/routes/get_route.dart';

import '../views/home_view.dart';
import '../views/contextual_cards_view.dart';
import '../bindings/home_binding.dart';
import '../bindings/contextual_cards_binding.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();
  static const initial = Routes.home;

  static final routes = [
    GetPage(
      name: _Paths.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.contextualCards,
      page: () => const ContextualCardsView(),
      binding: ContextualCardsBinding(),
    ),
  ];
}
