import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../model/match_score.dart';
import '../../../model/score/set_score.dart';
import '../../../src/generated/i18n/intl_strings.dart';
import '../../../widget/app_container.dart';
import '../../../widget/match_widget/score_column.dart';
import '../../../widget/match_widget/score_list.dart';
import '../../../widget/sliver_helpers.dart';
import 'match_current_scores.dart';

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

    return CustomScrollView(
      slivers: [
        SliverHelpers.sliverHeader(
          loc.matchDetailsTitle,
          textTheme,
        ),
        descriptionTile(loc, textTheme, colorScheme),
        MatchCurrentScores(match: match),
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
                points: match.counting.scores,
                textColor: colorScheme.onSurface,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(
            vertical: 8.0,
          ),
          sliver: SliverScoreList(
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
