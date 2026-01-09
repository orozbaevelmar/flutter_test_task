import 'dart:convert';
import 'dart:developer';

import 'package:flutter_test_task/core/constants/string_constants.dart';

const _tag = '[ ErrorUtils ]';

class ErrorUtils {
  static String handleApiError(dynamic responseData) {
    try {
      if (responseData == null) {
        return StringConstants.unknownErrorTryAgain;
      }

      // 1. If response is a String
      if (responseData is String) {
        // Try to parse it as JSON
        try {
          final decoded = jsonDecode(responseData);
          if (decoded is Map<String, dynamic>) {
            return _extractMessageFromMap(decoded);
          } else {
            // Just return raw string if not a JSON map
            return responseData;
          }
        } catch (e) {
          // If not JSON, treat it as a raw error string
          return responseData;
        }
      }

      // 2. If response is a Map
      if (responseData is Map<String, dynamic>) {
        return _extractMessageFromMap(responseData);
      }

      // 3. Other types
      return responseData.toString();
    } catch (e) {
      log('$_tag Unexpected error format: $e');
      return StringConstants.unknownErrorTryAgain;
    }
  }

  static String _extractMessageFromMap(Map<String, dynamic> map) {
    final message =
        map['message'] ??
        map['email'] ??
        map['resetCode'] ??
        map['password'] ??
        map['verificationCode'] ??
        map['phone'];

    if (message is String && message.isNotEmpty) {
      return message;
    }

    return StringConstants.unknownErrorTryAgain;
  }
}
