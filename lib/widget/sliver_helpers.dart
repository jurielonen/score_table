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

  static Widget sliverAnimatedSwitcher(Widget child) => SliverToBoxAdapter(
        child: AnimatedSwitcher(
          duration: Durations.medium2,
          layoutBuilder: (currentChild, previousChildren) => Stack(
            children: <Widget>[
              ...previousChildren,
              if (currentChild != null) currentChild,
            ],
          ),
          child: child,
        ),
      );
}
