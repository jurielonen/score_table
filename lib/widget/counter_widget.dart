import 'package:flutter/material.dart';

class CounterWidget extends StatelessWidget {
  final ValueChanged<int> countChanged;
  final int count;

  const CounterWidget({
    super.key,
    required this.countChanged,
    this.count = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.fromBorderSide(
          BorderSide(
            width: 1,
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
        borderRadius: const BorderRadius.all(Radius.circular(8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: count > 0 ? () => countChanged(count - 1) : null,
            icon: const Icon(Icons.remove),
          ),
          Container(
            constraints: const BoxConstraints(minWidth: 24),
            child: AnimatedSwitcher(
              duration: Durations.medium2,
              child: Text(
                key: ValueKey(count),
                count.toString(),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          IconButton(
            onPressed: () => countChanged(count + 1),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
