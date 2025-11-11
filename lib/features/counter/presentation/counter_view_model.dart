import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/counter_state.dart';

/// CounterViewModel autoDispose Provider 정의
final counterViewModelProvider =
    StateNotifierProvider.autoDispose<CounterViewModel, CounterState>(
  (ref) => CounterViewModel(),
);

/// 카운터 상태 관리 및 AsyncValue 규칙 적용 ViewModel
class CounterViewModel extends StateNotifier<CounterState> {
  CounterViewModel() : super(const CounterState());

  /// 증가 요청 로딩 → 데이터 순 업데이트 로직
  Future<void> increment() async {
    if (state.isBusy) return;
    state = state.copyWith(status: const AsyncLoading());

    try {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      state = state.copyWith(
        value: state.value + 1,
        status: const AsyncData<void>(null),
      );
    } on Exception catch (error, stackTrace) {
      state = state.copyWith(
        status: AsyncError<void>(error, stackTrace),
      );
    }
  }

  /// 상태 초기화 동작
  void reset() {
    if (state.isBusy) return;
    state = const CounterState();
  }
}
