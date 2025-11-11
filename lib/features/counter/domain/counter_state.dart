import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'counter_state.freezed.dart';

/// 카운터 값 및 비동기 상태 불변 모델
@freezed
class CounterState with _$CounterState {
  const factory CounterState({
    @Default(0) int value,
    @Default(AsyncData<void>(null)) AsyncValue<void> status,
  }) = _CounterState;

  const CounterState._();

  bool get isBusy => status.isLoading;
}
