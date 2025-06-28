import 'package:flutter/material.dart';

class SliverHelpers {
  static Widget sliverHeader(String title, TextTheme textTheme) =>
      SliverPadding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 8.0,
        ),
        sliver: SliverToBoxAdapter(
          child: Text(
            title,
            style: textTheme.headlineMedium,
          ),
        ),
      );
}
