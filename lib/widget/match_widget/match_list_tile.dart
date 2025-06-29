import 'package:flutter/material.dart';

import '../../model/match_score.dart';
import '../../service/router/router.dart';
import '../../src/generated/i18n/intl_strings.dart';

class MatchListTile extends StatelessWidget {
  final MatchScore match;
  const MatchListTile({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    final loc = IntlStrings.of(context);
    final textTheme = TextTheme.of(context);
    final colorScheme = ColorScheme.of(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        loc.versus(
          match.team1.displayName,
          match.team2.displayName,
        ),
        style: textTheme.bodyLarge,
      ),
      subtitle: Text(
        loc.matchDate(
          match.startTime,
        ),
        style: textTheme.labelSmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: Text(
        match.getScoreSummary(),
        style: textTheme.bodyMedium,
      ),
      onTap: () => MatchScreenRoute(matchId: match.id).go(context),
    );
  }
}
