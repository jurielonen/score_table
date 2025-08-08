import 'package:flutter/material.dart';

import '../../model/score/set_score.dart';
import '../../model/team.dart';
import '../app_container.dart';
import 'score_column.dart';

class SetScoreTile extends StatelessWidget {
  final Team team1, team2;
  final SetScore set;
  const SetScoreTile({
    super.key,
    required this.team1,
    required this.team2,
    required this.set,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        spacing: 16,
        children: [
          Expanded(
            child: AppContainer.primaryOutlined(
              child: ScoreColumn(
                teamName: team1.displayName,
                points: set.team1Games.toString(),
                textColor: colorScheme.onSurface,
              ),
            ),
          ),
          Expanded(
            child: AppContainer.secondaryOutlined(
              child: ScoreColumn(
                teamName: team2.displayName,
                points: set.team2Games.toString(),
                textColor: colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
