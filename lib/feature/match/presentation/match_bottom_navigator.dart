import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../model/match_score.dart';
import '../../../model/update_score_action.dart';
import '../../../src/generated/i18n/intl_strings.dart';
import '../../../theme/outlined_button_theme.dart';
import '../data/match_provider.dart';

class MatchBottomNavigator extends ConsumerWidget {
  final MatchScore match;
  const MatchBottomNavigator({
    super.key,
    required this.match,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = IntlStrings.of(context);
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: ColorScheme.of(context).outlineVariant,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 8,
                children: [
                  Flexible(
                    child: OutlinedButton(
                      style: AppOutlinedButtonThemes.buttonPrimary(context),
                      onPressed: () => ref
                          .read(matchNotifierProvider(match.id).notifier)
                          .addPoint(UpdateScoreAction.addPointToFirstTeam),
                      child: Text(
                        loc.matchPointButton(match.team1.displayName),
                      ),
                    ),
                  ),
                  Flexible(
                    child: OutlinedButton(
                      style: AppOutlinedButtonThemes.buttonSecondary(context),
                      onPressed: () => ref
                          .read(matchNotifierProvider(match.id).notifier)
                          .addPoint(UpdateScoreAction.addPointToSecondTeam),
                      child: Text(
                        loc.matchPointButton(match.team2.displayName),
                      ),
                    ),
                  ),
                ],
              ),
              OutlinedButton(
                style: AppOutlinedButtonThemes.errorButton(context),
                onPressed: () => ref
                    .read(matchNotifierProvider(match.id).notifier)
                    .undoLastPoint(),
                child: Text(loc.matchUndoLastPointButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
