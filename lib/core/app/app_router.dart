import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../modules/astrology/pages/astrology_hub_page.dart';
import '../../modules/astrology/pages/zodiac_compatibility_screen.dart';
import '../../modules/astrology/pages/zodiac_detail_screen.dart';
import '../../modules/chat/pages/chat_ai_screen.dart';
import '../../modules/home/page/home_page.dart';
import '../../modules/main/screen/main_screen.dart';
import '../../modules/onboarding/pages/onboarding_screen.dart';
import '../../modules/onboarding/pages/profile_birth_screen.dart';
import '../../modules/onboarding/pages/profile_interests_screen.dart';
import '../../modules/palmistry/pages/palm_analyzing_screen.dart';
import '../../modules/palmistry/pages/palm_camera_screen.dart';
import '../../modules/palmistry/pages/palm_error_screen.dart';
import '../../modules/palmistry/pages/palm_guide_screen.dart';
import '../../modules/palmistry/pages/palm_privacy_screen.dart';
import '../../modules/palmistry/pages/palm_result_screen.dart';
import '../../modules/palmistry/pages/palm_select_page.dart';
import '../../modules/premium/pages/premium_screen.dart';
import '../../modules/profile/pages/profile_page.dart';
import '../../modules/settings/screen/settings_screen.dart';
import '../../modules/splash/presentation/splash_screen.dart';
import '../../modules/tarot/pages/tarot_library_screen.dart';
import '../../modules/tarot/pages/tarot_pick_cards_screen.dart';
import '../../modules/tarot/pages/tarot_question_screen.dart';
import '../../modules/tarot/pages/tarot_result_screen.dart';
import '../../modules/tarot/pages/tarot_spreads_page.dart';
import 'route_path.dart';

part 'app_router.gr.dart';

@singleton
@AutoRouterConfig(
  replaceInRouteName: 'Screen|Page,Route',
)
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        // 01 · Splash
        CustomRoute(
          page: SplashRoute.page,
          path: Routers.splashScreen,
          transitionsBuilder: TransitionsBuilders.fadeIn,
          duration: const Duration(milliseconds: 450),
        ),

        // 02-04 · Onboarding & 05-06 · Profile setup
        AutoRoute(page: OnboardingRoute.page, path: Routers.onboardingScreen),
        AutoRoute(page: ProfileBirthRoute.page, path: Routers.profileBirthScreen),
        AutoRoute(
          page: ProfileInterestsRoute.page,
          path: Routers.profileInterestsScreen,
        ),

        // Core 5-Tab Main Shell (07/08, 19, 12, 24/27/28, 10)
        AutoRoute(
          page: MainRoute.page,
          path: Routers.mainScreen,
          children: [
            AutoRoute(page: HomeRoute.page, path: Routers.homePage),
            AutoRoute(page: TarotSpreadsRoute.page, path: Routers.tarotSpreadsPage),
            AutoRoute(page: PalmSelectRoute.page, path: Routers.palmSelectPage),
            AutoRoute(page: AstrologyHubRoute.page, path: Routers.astrologyHubPage),
            AutoRoute(page: ProfileRoute.page, path: Routers.profilePage),
          ],
        ),

        // 09 · Chat AI & 11 · Premium
        AutoRoute(page: ChatAiRoute.page, path: Routers.chatAiScreen),
        AutoRoute(page: PremiumRoute.page, path: Routers.premiumScreen),

        // 13-18 · Palmistry flow
        AutoRoute(page: PalmGuideRoute.page, path: Routers.palmGuideScreen),
        AutoRoute(page: PalmCameraRoute.page, path: Routers.palmCameraScreen),
        AutoRoute(page: PalmAnalyzingRoute.page, path: Routers.palmAnalyzingScreen),
        AutoRoute(page: PalmResultRoute.page, path: Routers.palmResultScreen),
        AutoRoute(page: PalmErrorRoute.page, path: Routers.palmErrorScreen),
        AutoRoute(page: PalmPrivacyRoute.page, path: Routers.palmPrivacyScreen),

        // 20-23 · Tarot flow
        AutoRoute(page: TarotQuestionRoute.page, path: Routers.tarotQuestionScreen),
        AutoRoute(page: TarotPickCardsRoute.page, path: Routers.tarotPickCardsScreen),
        AutoRoute(page: TarotResultRoute.page, path: Routers.tarotResultScreen),
        AutoRoute(page: TarotLibraryRoute.page, path: Routers.tarotLibraryScreen),

        // 25-26 · Astrology flow
        AutoRoute(
          page: ZodiacCompatibilityRoute.page,
          path: Routers.zodiacCompatibilityScreen,
        ),
        AutoRoute(page: ZodiacDetailRoute.page, path: Routers.zodiacDetailScreen),

        // Legacy Settings
        AutoRoute(page: SettingsRoute.page, path: Routers.settingsScreen),
      ];
}
