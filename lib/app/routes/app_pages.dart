import 'package:get/get.dart';

import '../../modules/favorites/favorites_binding.dart';
import '../../modules/favorites/favorites_screen.dart';
import '../../modules/history/history_binding.dart';
import '../../modules/history/history_screen.dart';
import '../../modules/onboarding/onboarding_binding.dart';
import '../../modules/onboarding/onboarding_screen.dart';
import '../../modules/phrasebook/phrasebook_binding.dart';
import '../../modules/phrasebook/phrasebook_screen.dart';
import '../../modules/premium/premium_binding.dart';
import '../../modules/premium/premium_screen.dart';
import '../../modules/settings/settings_binding.dart';
import '../../modules/settings/settings_screen.dart';
import '../../modules/splash/splash_binding.dart';
import '../../modules/splash/splash_screen.dart';
import '../../modules/translate/translate_binding.dart';
import '../../modules/translate/translate_screen.dart';
import 'app_routes.dart';

abstract class AppPages {
  static const _tabTransition = Transition.fadeIn;
  static const _tabDuration = Duration(milliseconds: 260);
  static const _standardTransition = Transition.cupertino;
  static const _standardDuration = Duration(milliseconds: 320);

  static final pages = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 420),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
      binding: OnboardingBinding(),
      transition: _standardTransition,
      transitionDuration: _standardDuration,
    ),
    GetPage(
      name: AppRoutes.translate,
      page: () => const TranslateScreen(),
      binding: TranslateBinding(),
      transition: _tabTransition,
      transitionDuration: _tabDuration,
    ),
    GetPage(
      name: AppRoutes.history,
      page: () => const HistoryScreen(),
      binding: HistoryBinding(),
      transition: _tabTransition,
      transitionDuration: _tabDuration,
    ),
    GetPage(
      name: AppRoutes.favorites,
      page: () => const FavoritesScreen(),
      binding: FavoritesBinding(),
      transition: _tabTransition,
      transitionDuration: _tabDuration,
    ),
    GetPage(
      name: AppRoutes.phrasebook,
      page: () => const PhrasebookScreen(),
      binding: PhrasebookBinding(),
      transition: _tabTransition,
      transitionDuration: _tabDuration,
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsScreen(),
      binding: SettingsBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: _standardDuration,
    ),
    GetPage(
      name: AppRoutes.premium,
      page: () => const PremiumScreen(),
      binding: PremiumBinding(),
      fullscreenDialog: true,
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 360),
    ),
  ];
}
