import 'package:flutter/cupertino.dart';
import 'package:flutter_tdd/core/localization/translate.dart';

extension Validator on String {
  String? noValidate() {
    return null;
  }

  String? validateEmpty({String? message}) {
    if (trim().isEmpty) {
      return message ?? Translate.s.fillField;
    }
    return null;
  }

  String? validateName({String? message}) {
    if (trim().isEmpty) {
      return message ?? Translate.s.fillField;
    } else if (length < 8 || length > 30) {
      return message ?? Translate.s.nameValidation;
    }
    return null;
  }

  String? validatePassword({String? message}) {
    if (trim().isEmpty) {
      return message ?? Translate.s.fillField;
    } else if (!RegExp(
            r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$')
        .hasMatch(this)) {
      return message ?? Translate.s.passValidation;
    }
    return null;
  }

  String? validateEmail({String? message}) {
    if (trim().isEmpty) {
      return message ?? Translate.s.fillField;
    } else if (!RegExp(
            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(this)) {
      return message ?? Translate.s.mailValidation;
    }
    return null;
  }

  String? validateEmailORNull({String? message}) {
    if (trim().isNotEmpty) {
      if (!RegExp(
              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
          .hasMatch(this)) {
        return message ?? Translate.s.mailValidation;
      }
    }
    return null;
  }

  String? validatePhone({String? message}) {
    if (trim().isEmpty) {
      return message ?? Translate.s.fillField;
    } else if (length < 9) {
      return message ?? Translate.s.phoneValidation;
    }else if (!trim().startsWith("5")) {
      return "رقم الهاتف يجب أن يبدأ بـ 5";
    }
    return null;
  }

  String? validatePhoneOrNull({String? message}) {
    if (trim().isEmpty) {
      return null;
    } else if (!RegExp(
                r'(^\+[0-9]{2}|^\+[0-9]{2}\(0\)|^\(\+[0-9]{2}\)\(0\)|^00[0-9]{2}|^0)([0-9]{9}$|[0-9\-\s]{10}$)')
            .hasMatch(this) ||
        length < 10) {
      return message ?? Translate.s.phoneValidation;
    }
    return null;
  }

  String? validatePasswordConfirm({required String pass, String? message}) {
    if (trim().isEmpty) {
      return message ?? Translate.s.fillField;
    } else if (this != pass) {
      return message ?? Translate.s.confirmValidation;
    }
    return null;
  }

  String? validateNationalId() {
    if (trim().isEmpty) {
      return "من فضلك أدخل الرقم الوطني";
    } else if (length == 10 && !trim().startsWith("1")) {
      return "التسجيل حالياً متاح فقط للمواطنين السعوديين ";
    }else if (length < 10) {
      return "تأكد من الرقم المدخل.";
    }
    return null;
  }
}

String? validateDropDown(dynamic model, {String? message}) {
  if (model == null) {
    return message ?? Translate.s.fillField;
  }
  return null;
}

bool validatePin(String pin) {
  // Check if the pin is exactly 6 digits long
  if (pin.length != 6) return false;

  // Check if all characters are digits
  if (!RegExp(r'^\d{6}$').hasMatch(pin)) return false;

  // Check for sequential numbers (e.g., 123456 or 654321)
  final sequentialPatterns = [
    '012345',
    '123456',
    '234567',
    '345678',
    '456789',
    '567890',
    '987654',
    '876543',
    '765432',
    '654321',
    '543210'
  ];
  if (sequentialPatterns.any((pattern) => pin.contains(pattern))) {
    return false;
  }

  // Check for repeated digits more than 3 times (e.g., 111222)
  for (var i = 0; i <= 9; i++) {
    String repeatedPattern = '$i$i$i';
    if (pin.contains(repeatedPattern)) {
      return false;
    }
  }

  return true;
}
