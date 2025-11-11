import 'package:flutter/widgets.dart';

/// 앱 실행 전에 필요한 SDK 및 바인딩 준비 절차
Future<void> initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  // TODO: Firebase.initializeApp(), Remote Config, Logger 등 추가 초기화 훅 연결 작업
}
