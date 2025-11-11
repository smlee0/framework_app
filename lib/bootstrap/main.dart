import 'package:flutter/material.dart';

import '../shell/app_shell.dart';
import 'app_initializer.dart';
import 'provider_scope.dart';

/// 앱 전체 엔트리 포인트 및 환경 분기 기준
Future<void> main() async {
  await initializeApp();
  runApp(
    buildBootstrapScope(
      const AppShell(),
    ),
  );
}
