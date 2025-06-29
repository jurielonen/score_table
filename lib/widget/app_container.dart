import 'package:flutter/material.dart';

enum ContainerType {
  primary,
  secondary,
  primaryOutlined,
  secondaryOutlined,
  outlined;

  BoxDecoration getDecoration(ColorScheme colorScheme) => switch (this) {
        primary => BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: const BorderRadius.all(Radius.circular(12)),
          ),
        secondary => BoxDecoration(
            color: colorScheme.secondaryContainer,
            borderRadius: const BorderRadius.all(Radius.circular(12)),
          ),
        primaryOutlined => BoxDecoration(
            color: colorScheme.surface,
            border: Border.all(
              color: colorScheme.primaryContainer,
              width: 2,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(12)),
          ),
        secondaryOutlined => BoxDecoration(
            color: colorScheme.surface,
            border: Border.all(
              color: colorScheme.secondaryContainer,
              width: 2,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(12)),
          ),
        outlined => BoxDecoration(
            color: colorScheme.surface,
            border: Border.all(color: colorScheme.outlineVariant),
            borderRadius: const BorderRadius.all(Radius.circular(12)),
          ),
      };

  EdgeInsets? get padding => EdgeInsets.all(24);
}

class AppContainer extends StatelessWidget {
  final ContainerType containerType;
  final Widget child;
  const AppContainer.primary({
    super.key,
    required this.child,
  }) : containerType = ContainerType.primary;
  const AppContainer.secondary({
    super.key,
    required this.child,
  }) : containerType = ContainerType.secondary;
  const AppContainer.primaryOutlined({
    super.key,
    required this.child,
  }) : containerType = ContainerType.primaryOutlined;
  const AppContainer.secondaryOutlined({
    super.key,
    required this.child,
  }) : containerType = ContainerType.secondaryOutlined;
  const AppContainer.outlined({
    super.key,
    required this.child,
  }) : containerType = ContainerType.outlined;

  @override
  Widget build(BuildContext context) => Container(
        decoration: containerType.getDecoration(ColorScheme.of(context)),
        padding: containerType.padding,
        constraints: BoxConstraints(minHeight: 110),
        child: child,
      );
}
