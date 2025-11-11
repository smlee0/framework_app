import 'package:flutter/material.dart';

import '../core/config/app_constants.dart';
import 'localization/localization_support.dart';
import 'routes/app_router.dart';
import 'theme/app_theme.dart';

/// MaterialApp 수준 설정 전용 최상위 UI 셸
class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: AppTheme.light(),
      localizationsDelegates: LocalizationSupport.delegates,
      supportedLocales: LocalizationSupport.supportedLocales,
      home: AppRouter.initialRoute,
    );
  }
}
