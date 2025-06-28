import 'package:flutter/material.dart';

import 'app_color.dart';
import 'app_text.dart';

class AppTheme {
  static ThemeData theme({ColorScheme colorScheme = AppColor.lightScheme}) {
    final textTheme = AppText.theme(colorScheme);
    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      appBarTheme: AppBarTheme(
        titleTextStyle: textTheme.headlineMedium,
      ),
      textTheme: textTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      canvasColor: colorScheme.surface,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          textStyle: textTheme.labelLarge,
          minimumSize: Size(double.infinity, 48.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
      ),
    );
  }
}
