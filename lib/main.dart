import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import 'app.dart';
import 'shared/localization/localization_setup.dart';

/// Entry point of the application.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize localization before running the app.
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: LocalizationSetup.supportedLocales,
      path: LocalizationSetup.translationsPath,
      fallbackLocale: LocalizationSetup.fallbackLocale,
      child: const MyApp(),
    ),
  );
}