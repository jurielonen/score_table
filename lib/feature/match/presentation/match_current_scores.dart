import 'package:flutter/material.dart';

import '../../../model/counting/point_counting.dart';
import '../../../model/counting/set_counting.dart';
import '../../../model/match_score.dart';
import '../../../model/score/interface_score.dart';
import '../../../model/score/set_score.dart';
import '../../../src/generated/i18n/intl_strings.dart';
import '../../../widget/match_widget/game_score_tile.dart';
import '../../../widget/match_widget/set_score_tile.dart';
import '../../../widget/sliver_helpers.dart';

class MatchCurrentScores extends StatelessWidget {
  final MatchScore match;
  const MatchCurrentScores({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    final loc = IntlStrings.of(context);
    final counting = match.counting;
    IScore? currentGame;
    SetScore? currentSet;
    if (counting is SetMatchCounting) {
      currentGame = counting.currentScore;
      currentSet = counting.currentSet;
    } else if (counting is PointMatchCounting) {
      currentGame = counting.currentScore;
    }

    if (currentGame == null && currentSet == null) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Text(loc.noCurrentScores),
          ),
        ),
      );
    }

    return SliverMainAxisGroup(slivers: [
      if (currentGame != null)
        currentGameTile(
          loc,
          Theme.of(context).textTheme,
          Theme.of(context).colorScheme,
          currentGame,
        ),
      if (currentSet != null)
        currentSetTile(
          loc,
          Theme.of(context).textTheme,
          Theme.of(context).colorScheme,
          currentSet,
        ),
    ]);
  }

  Widget currentGameTile(
    IntlStrings loc,
    TextTheme textTheme,
    ColorScheme colorScheme,
    IScore currentGame,
  ) {
    return SliverMainAxisGroup(
      slivers: [
        SliverHelpers.sliverHeader(
          loc.currentGame,
          textTheme,
        ),
        SliverToBoxAdapter(
          child: GameScoreTile(
            team1: match.team1,
            team2: match.team2,
            score: currentGame,
          ),
        ),
      ],
    );
  }

  Widget currentSetTile(
    IntlStrings loc,
    TextTheme textTheme,
    ColorScheme colorScheme,
    SetScore currentSet,
  ) {
    return SliverMainAxisGroup(
      slivers: [
        SliverHelpers.sliverHeader(
          loc.currentSet,
          textTheme,
        ),
        SliverToBoxAdapter(
          child: SetScoreTile(
            team1: match.team1,
            team2: match.team2,
            set: currentSet,
          ),
        ),
      ],
    );
  }
}
