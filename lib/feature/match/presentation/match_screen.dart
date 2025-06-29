import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../model/match_score.dart';
import '../../../src/generated/i18n/intl_strings.dart';
import '../data/match_provider.dart';
import 'match_body.dart';
import 'match_bottom_navigator.dart';

class MatchScreen extends ConsumerWidget {
  final String matchId;
  const MatchScreen({super.key, required this.matchId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = IntlStrings.of(context);
    final matchAsync = ref.watch(matchNotifierProvider(matchId));
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.matchTitle),
      ),
      body: matchAsync.when(
        data: (match) => MatchBody(match: match),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Text(loc.matchErrorLoading),
        ),
      ),
      bottomNavigationBar: bottomNavigationBar(matchAsync),
    );
  }

  Widget? bottomNavigationBar(
    AsyncValue<MatchScore> matchAsync,
  ) {
    return matchAsync.whenOrNull(
      data: (match) {
        if (match.status.isComplete) return null;

        return MatchBottomNavigator(
          match: match,
        );
      },
    );
  }
}
