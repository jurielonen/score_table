import 'package:flutter/material.dart';

class AppText {
  static const TextStyle jakartaTextStyle = TextStyle(
    fontFamily: 'PlusJakartaSans',
  );

  static final TextStyle heading = jakartaTextStyle.copyWith(
    fontWeight: FontWeight.w600,
    fontSize: 18,
    height: 1.28,
  );

  static final TextStyle headingLarge = jakartaTextStyle.copyWith(
    fontWeight: FontWeight.w600,
    fontSize: 24,
    height: 1.24,
  );

  static final TextStyle text = jakartaTextStyle.copyWith(
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 1.5,
  );

  static final TextStyle text500 = text.copyWith(
    fontWeight: FontWeight.w500,
  );

  static final TextStyle caption = jakartaTextStyle.copyWith(
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 1.5,
  );

  static final TextStyle buttonText = jakartaTextStyle.copyWith(
    fontWeight: FontWeight.w700,
    fontSize: 16,
    height: 1.5,
  );

  static TextTheme theme(ColorScheme colorScheme) => TextTheme(
        headlineLarge: headingLarge.copyWith(color: colorScheme.onSurface),
        headlineMedium: heading.copyWith(color: colorScheme.onSurface),
        headlineSmall: text500.copyWith(color: colorScheme.onSurface),
        bodyLarge: text500.copyWith(color: colorScheme.onSurface),
        bodyMedium: text.copyWith(color: colorScheme.onSurface),
        labelLarge: buttonText.copyWith(color: colorScheme.onSurface),
        labelSmall: caption.copyWith(color: colorScheme.onSurface),
      );
}
