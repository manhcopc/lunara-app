/// [Routers] contains all route paths for Lunara (Screens 01–28).
class Routers {
  // 6.1 Splash, Onboarding & Profile
  static const splashScreen = '/';
  static const onboardingScreen = '/onboarding';
  static const profileBirthScreen = '/profile-birth';
  static const profileInterestsScreen = '/profile-interests';

  // 6.2 Core Main 5-Tab Shell
  static const mainScreen = '/main';
  static const homePage = 'home';
  static const tarotSpreadsPage = 'tarot';
  static const palmSelectPage = 'palmistry';
  static const astrologyHubPage = 'astrology';
  static const profilePage = 'profile';

  // 6.6 / 6.8 Chat AI & Premium
  static const chatAiScreen = '/chat-ai';
  static const premiumScreen = '/premium';

  // 6.4 Palmistry flow
  static const palmGuideScreen = '/palmistry/guide';
  static const palmCameraScreen = '/palmistry/camera';
  static const palmAnalyzingScreen = '/palmistry/analyzing';
  static const palmResultScreen = '/palmistry/result';
  static const palmErrorScreen = '/palmistry/error';
  static const palmPrivacyScreen = '/palmistry/privacy';

  // 6.3 Tarot flow
  static const tarotQuestionScreen = '/tarot/question';
  static const tarotPickCardsScreen = '/tarot/pick';
  static const tarotResultScreen = '/tarot/result';
  static const tarotLibraryScreen = '/tarot/library';

  // 6.5 Astrology flow
  static const zodiacCompatibilityScreen = '/astrology/compatibility';
  static const zodiacDetailScreen = '/astrology/detail';

  // Legacy Settings route preserved
  static const settingsScreen = '/settings';
}
