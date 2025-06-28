import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../src/generated/i18n/intl_strings.dart';

abstract class ChipItem {
  Widget getChip(IntlStrings loc);
  String getTooltip(IntlStrings loc);
}

class CustomChoiceChip<T extends ChipItem> extends ConsumerWidget {
  final T? selected;
  final List<T> selections;
  final ValueSetter<T?> onChanged;
  const CustomChoiceChip({
    super.key,
    required this.selections,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = IntlStrings.of(context);
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: selections
          .map(
            (e) => ChoiceChip(
              selected: e == selected,
              onSelected: (selected) => onChanged(selected ? e : null),
              label: e.getChip(loc),
              tooltip: e.getTooltip(loc),
            ),
          )
          .toList(),
    );
  }
}
