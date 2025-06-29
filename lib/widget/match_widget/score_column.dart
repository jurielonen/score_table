import 'package:flutter/material.dart';

import '../../theme/spacer.dart';

class ScoreColumn extends StatelessWidget {
  final String teamName, points;
  final Color textColor;
  const ScoreColumn({
    super.key,
    required this.teamName,
    required this.points,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          teamName,
          style: textTheme.bodyLarge?.copyWith(
            color: textColor,
          ),
        ),
        VSpacer.small,
        Text(
          points,
          style: textTheme.headlineLarge?.copyWith(
            color: textColor,
          ),
        ),
      ],
    );
  }
}
