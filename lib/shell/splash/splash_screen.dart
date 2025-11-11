import 'package:flutter/material.dart';

/// 앱 실행 직후 단 한 번 노출되는 기본 Splash 화면
/// 실제 초기화 로직과 조건부 라우팅은 bootstrap 단계 제어 범위
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Loading...', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
