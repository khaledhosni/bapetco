import 'package:flutter/material.dart';

/// Defines the supported locales and translation configuration for easy_localization.
class LocalizationSetup {
  LocalizationSetup._();

  /// All supported locales for the application.
  static const supportedLocales = [
    Locale('en'),
    Locale('ar'),
  ];

  /// Locale used when no translation exists for the requested locale.
  static const fallbackLocale = Locale('en');

  /// Location of translation files.
  static const translationsPath = 'assets/translations';
}