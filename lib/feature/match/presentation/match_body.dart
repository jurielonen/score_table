import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../model/game_score.dart';
import '../../../model/match_score.dart';
import '../../../model/set_score.dart';
import '../../../src/generated/i18n/intl_strings.dart';
import '../../../widget/app_container.dart';
import '../../../widget/match_widget/game_score_tile.dart';
import '../../../widget/match_widget/score_column.dart';
import '../../../widget/match_widget/set_score_list.dart';
import '../../../widget/match_widget/set_score_tile.dart';
import '../../../widget/sliver_helpers.dart';

class MatchBody extends ConsumerWidget {
  final MatchScore match;
  const MatchBody({
    super.key,
    required this.match,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = IntlStrings.of(context);
    final textTheme = TextTheme.of(context);
    final colorScheme = ColorScheme.of(context);

    final currentGame = match.currentGame;
    final currentSet = match.currentSet;
    return CustomScrollView(
      slivers: [
        SliverHelpers.sliverHeader(
          loc.matchDetailsTitle,
          textTheme,
        ),
        descriptionTile(loc, textTheme, colorScheme),
        if (currentGame != null)
          currentGameTile(
            loc,
            textTheme,
            colorScheme,
            currentGame,
          ),
        if (currentSet != null)
          currentSetTile(
            loc,
            textTheme,
            colorScheme,
            currentSet,
          ),
        SliverHelpers.sliverHeader(
          loc.score,
          textTheme,
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: 8.0,
          ),
          sliver: SliverToBoxAdapter(
            child: AppContainer.outlined(
              child: ScoreColumn(
                teamName: loc.sets,
                points: match.setScores,
                textColor: colorScheme.onSurface,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(
            vertical: 8.0,
          ),
          sliver: SliverSetScoreList(
            match: match,
          ),
        ),
      ],
    );
  }

  Widget descriptionTile(
    IntlStrings loc,
    TextTheme textTheme,
    ColorScheme colorScheme,
  ) =>
      SliverToBoxAdapter(
        child: ListTile(
          title: Text(
            loc.versus(
              match.team1.displayName,
              match.team2.displayName,
            ),
          ),
          subtitle: Text(
            '${match.settings.sport.getTooltip(loc)} - ${loc.matchDate(match.startTime)}',
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );

  Widget currentGameTile(
    IntlStrings loc,
    TextTheme textTheme,
    ColorScheme colorScheme,
    GameScore currentGame,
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
            game: currentGame,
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

  Widget setScoreTile(
    IntlStrings loc,
    TextTheme textTheme,
    ColorScheme colorScheme,
    SetScore set,
  ) {
    return SliverMainAxisGroup(
      slivers: [
        SliverHelpers.sliverHeader(
          loc.sets,
          textTheme,
        ),
      ],
    );
  }
}
