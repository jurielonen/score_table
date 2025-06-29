import 'package:flutter/material.dart';

import '../../model/game_score.dart';
import '../../model/team.dart';
import '../app_container.dart';
import 'score_column.dart';

class GameScoreTile extends StatelessWidget {
  final Team team1, team2;
  final GameScore game;
  const GameScoreTile({
    super.key,
    required this.team1,
    required this.team2,
    required this.game,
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
            child: AppContainer.primary(
              child: ScoreColumn(
                teamName: team1.displayName,
                points: game.getTeam1PointsDisplay(),
                textColor: colorScheme.onPrimaryContainer,
              ),
            ),
          ),
          Expanded(
            child: AppContainer.secondary(
              child: ScoreColumn(
                teamName: team2.displayName,
                points: game.getTeam2PointsDisplay(),
                textColor: colorScheme.onSecondaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
