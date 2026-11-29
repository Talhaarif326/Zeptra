import 'package:flutter_dotenv/flutter_dotenv.dart';

// Read environment-specific configuration after dotenv is loaded in main().
class AppConstant {
  static String baseUrl = dotenv.get('BASE_URL');
}
