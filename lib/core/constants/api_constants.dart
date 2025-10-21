import 'package:flutter/foundation.dart';

class ApiConstants {
  static const String _actualBaseUrl = 'https://api.mocklets.com/p26';
  static const String _corsProxy = 'https://api.allorigins.win/raw?url=';

  static String get baseUrl => kIsWeb ? '' : _actualBaseUrl;

  static String getFullUrl(String endpoint) {
    if (kIsWeb) {
      return '$_corsProxy$_actualBaseUrl$endpoint';
    }
    return '$_actualBaseUrl$endpoint';
  }

  static const String lessThanTwoEndpoint = '/mock1';
  static const String moreThanTwoEndpoint = '/mock2';

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
