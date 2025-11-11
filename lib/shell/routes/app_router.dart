import 'package:flutter/widgets.dart';

import '../../features/counter/presentation/counter_page.dart';

/// 단일 페이지 앱 기준 기본 라우트 정의
/// 추후 GoRouter/AutoRoute 등으로 교체하기 위한 라우터 추상화
class AppRouter {
  static Widget get initialRoute => const CounterPage();
}
