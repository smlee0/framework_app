import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:framework_app/features/counter/presentation/counter_view_model.dart';

void main() {
  group('CounterViewModel', () {
    test('increments value and resets loading state', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(counterViewModelProvider.notifier);

      final future = notifier.increment();
      expect(
        container.read(counterViewModelProvider).status,
        const AsyncLoading<void>(),
      );

      await future;

      final state = container.read(counterViewModelProvider);
      expect(state.value, 1);
      expect(state.status, const AsyncData<void>(null));
    });

    test('reset brings the state back to defaults', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(counterViewModelProvider.notifier);
      await notifier.increment();

      notifier.reset();

      final state = container.read(counterViewModelProvider);
      expect(state.value, 0);
      expect(state.status, const AsyncData<void>(null));
    });
  });
}
