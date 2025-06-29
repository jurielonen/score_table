import 'package:flutter/material.dart';

import 'app_text.dart';

class AppOutlinedButtonThemes {
  static ButtonStyle _outlinedButtonBase(Color color, Color textColor) =>
      ButtonStyle(
        shadowColor: WidgetStateProperty.all(Colors.transparent),
        textStyle: WidgetStateProperty.all(
          AppText.text500,
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
        ),
        padding: WidgetStateProperty.all(
          const EdgeInsets.symmetric(vertical: 10.0, horizontal: 24.0),
        ),
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.any((element) => WidgetState.disabled == element)) {
            return color.withValues(alpha: 0.5);
          } else if (states.any((element) => WidgetState.pressed == element)) {
            return color.withValues(alpha: 0.2);
          } else if (states.any((element) => [
                WidgetState.hovered,
                WidgetState.focused,
              ].contains(element))) {
            return color.withValues(alpha: 0.3);
          }
          return color;
        }),
        overlayColor: WidgetStatePropertyAll(color.withValues(alpha: 0.1)),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.any((element) => WidgetState.disabled == element)) {
            return textColor.withValues(alpha: 0.5);
          }
          return textColor;
        }),
      );

  static ButtonStyle buttonPrimary(BuildContext context) {
    final colorScheme = ColorScheme.of(context);
    return _outlinedButtonBase(colorScheme.primary, colorScheme.onPrimary);
  }

  static ButtonStyle buttonSecondary(BuildContext context) {
    final colorScheme = ColorScheme.of(context);
    return _outlinedButtonBase(colorScheme.secondary, colorScheme.onSecondary);
  }

  static ButtonStyle errorButton(BuildContext context) {
    final colorScheme = ColorScheme.of(context);
    return _outlinedButtonBase(colorScheme.surface, colorScheme.error).copyWith(
      side: WidgetStateProperty.all(
        BorderSide(color: colorScheme.error),
      ),
      overlayColor: WidgetStatePropertyAll(
        colorScheme.error.withValues(
          alpha: 0.1,
        ),
      ),
    );
  }
}
