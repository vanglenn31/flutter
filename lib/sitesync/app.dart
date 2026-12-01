import 'package:flutter/material.dart';
import 'package:my_first_app/sitesync/features/authentication/view/login_view.dart';
import 'package:my_first_app/sitesync/resources/theme/app_theme.dart';


class SiteSyncApp extends StatelessWidget {
  const SiteSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'SiteSync',

      theme: AppTheme.lightTheme,

      home: const LoginView(),
    );
  }
}