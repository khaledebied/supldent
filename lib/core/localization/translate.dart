import 'package:flutter/material.dart';
import 'package:flutter_tdd/generated/l10n.dart';

/// Single entry-point for localized strings.
///
/// Usage (no BuildContext needed):
/// ```dart
/// Translate.s.keyName
/// ```
class Translate {
  Translate._();

  /// Returns the current [S] instance without requiring a [BuildContext].
  /// Safe to call anywhere after the app locale has been initialized.
  static S get s => S.current;

  /// Initializes a specific locale for unit / widget tests.
  static Future<void> initForTest({String? languageCode}) async {
    await S.load(Locale(languageCode ?? 'en'));
  }
}
