import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import '../../model/counting/point_counting.dart';
import '../../model/counting/set_counting.dart';
import '../../model/match_score.dart';
import '../../model/score/point_score.dart';
import '../../model/score/set_score.dart';
import '../../model/team.dart';
import '../../src/generated/i18n/intl_strings.dart';
import '../pressable_container.dart';
import 'game_score_tile.dart';
import 'set_score_tile.dart';

class SliverScoreList extends StatelessWidget {
  final MatchScore match;
  const SliverScoreList({
    super.key,
    required this.match,
  });

  @override
  Widget build(BuildContext context) {
    return switch (match.counting) {
      MatchSets(:final sets) => SetScoreList(
          team1: match.team1,
          team2: match.team2,
          sets: sets,
        ),
      MatchPoints(:final games) => GameScoreList(
          team1: match.team1,
          team2: match.team2,
          games: games,
        ),
      _ => SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Center(
              child: Text('Unimplemented score type'),
            ),
          ),
        ),
    };
  }
}

class SetScoreList extends StatelessWidget {
  final Team team1, team2;
  final List<SetScore> sets;
  const SetScoreList(
      {super.key,
      required this.team1,
      required this.team2,
      required this.sets});

  @override
  Widget build(BuildContext context) {
    final loc = IntlStrings.of(context);
    return SliverList.list(
      children: sets
          .mapIndexed(
            (index, set) => Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: PressableContainer(
                onTap: () {},
                child: Row(
                  children: [
                    Text(
                      loc.setNumber(index + 1),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Expanded(
                      child: SetScoreTile(
                        team1: team1,
                        team2: team2,
                        set: set,
                      ),
                    ),
                    Icon(Icons.navigate_next),
                  ],
                ),
              ),
            ),
          )
          .toList()
          .reversed
          .toList(),
    );
  }
}

class GameScoreList extends StatelessWidget {
  final Team team1, team2;
  final List<PointScore> games;
  const GameScoreList(
      {super.key,
      required this.team1,
      required this.team2,
      required this.games});

  @override
  Widget build(BuildContext context) {
    final loc = IntlStrings.of(context);
    return SliverList.list(
      children: games
          .mapIndexed(
            (index, game) => Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: PressableContainer(
                onTap: () {},
                child: Row(
                  children: [
                    Text(
                      loc.gameNumber(index + 1),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Expanded(
                      child: GameScoreTile(
                        team1: team1,
                        team2: team2,
                        score: game,
                      ),
                    ),
                    Icon(Icons.navigate_next),
                  ],
                ),
              ),
            ),
          )
          .toList()
          .reversed
          .toList(),
    );
  }
}
