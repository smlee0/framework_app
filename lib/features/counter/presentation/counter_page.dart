import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'counter_view_model.dart';

/// Stateless + ViewModel 패턴 데모 화면
class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(counterViewModelProvider);
    final notifier = ref.read(counterViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riverpod Counter'),
        actions: [
          IconButton(
            tooltip: 'Reset',
            onPressed: state.isBusy ? null : notifier.reset,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Stateless + ViewModel 샘플',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              '현재 값: ${state.value}',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: state.isBusy ? null : notifier.increment,
              icon: state.isBusy
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.add),
              label: const Text('증가시키기'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Center(
                child: state.status.when(
                  data: (_) => const Text('준비 완료'),
                  loading: () => const Text('처리 중...'),
                  error: (error, _) => Text(
                    '에러: $error',
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(color: Colors.red),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
