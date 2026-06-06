import 'package:flutter_dotenv/flutter_dotenv.dart';

class ServerConstants {
  static final String serverUrl = dotenv.env['BASE_URL']!;
}
