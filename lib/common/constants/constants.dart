import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  AppConstants._();
  static const nameApp = 'Lunara';
  static final String baseUrlFunction = dotenv.env['API_URL_FUNCTION'] ?? '';

  static const String androidPackageName = 'com.lunara.astrology';
  static const String iosPackageName = 'com.lunara.astrology';
  static const String appStoreId = '6754014248';

  static const titleHome = 'Hôm nay';
  static const titleTarot = 'Tarot';
  static const titlePalmistry = 'Chỉ tay';
  static const titleAstrology = 'Cung & Sao';
  static const titleProfile = 'Tôi';
}
