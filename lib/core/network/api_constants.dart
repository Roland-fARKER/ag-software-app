import 'package:flutter/foundation.dart';

class ApiConstants {
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:3000';
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.0.14:3000';
    } else {
      return 'http://localhost:3000'; // iOS simulator uses localhost
    }
  }
}
