import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 공통 ProviderScope 래퍼 구성
Widget buildBootstrapScope(Widget child) {
  return ProviderScope(child: child);
}
