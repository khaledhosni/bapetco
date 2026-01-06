import 'package:badr_final_project/shared/theme/util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;

import 'package:easy_localization/easy_localization.dart' ;

import 'shared/routes/app_pages.dart';
import 'shared/routes/app_routes.dart';
import 'shared/theme/app_theme.dart';

/// Root widget of the application that wires up GetX and localization.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    // Use with Google Fonts package to use downloadable fonts
    TextTheme textTheme = createTextTheme(context, "Cairo", "Cairo");

    MaterialTheme theme = MaterialTheme(textTheme);
    return GetMaterialApp(
      title: 'app_name'.tr(),
      debugShowCheckedModeBanner: false,
      theme: theme.dark(),

      // Localization wiring.
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,

      initialRoute: AppRoutes.login,
      getPages: AppPages.pages,
    );
  }
}
