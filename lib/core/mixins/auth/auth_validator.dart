import 'dart:developer';

import 'package:flutter_test_task/core/constants/string_constants.dart';

mixin Validator {
  // Email validation
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return StringConstants.required;
    } else if (!RegExp(
      r'^.+@[a-zA-Z]+\.[a-zA-Z]+(\.?[a-zA-Z]+)$',
    ).hasMatch(value)) {
      return StringConstants.invalidEmail;
    }
    return null;
  }

  // Password validation
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return StringConstants.required;
    }

    final hasUppercase = RegExp(r'[A-Z]').hasMatch(value);
    final hasLowercase = RegExp(r'[a-z]').hasMatch(value);
    final hasNumberOrSpecial = RegExp(
      r'[0-9!@#$%^&*(),.?":{}|<>]',
    ).hasMatch(value);

    if (value.length < 7) {
      return StringConstants.passwordMinLen;
    }

    if (!hasUppercase) {
      return StringConstants.atLeastOneUppercase;
    }
    if (!hasLowercase) {
      return StringConstants.atLeastOneLowercase;
    }
    if (!hasNumberOrSpecial) {
      return StringConstants.atLeastNumberOrSpecialChar;
    }

    return null;
  }

  // Confirm password validation
  String? validateRepeatPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return StringConstants.required;
    } else if (value != password) {
      return StringConstants.confirmPasswordDoesNotMatch;
    }
    return null;
  }

  // Name validation
  String? validateRequiredField(String? value) {
    if (value == null || value.isEmpty) {
      return StringConstants.required;
    }
    return null;
  }
}
