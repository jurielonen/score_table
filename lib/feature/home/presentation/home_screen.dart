import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../extension/async_value_extension.dart';
import '../../../model/match_score.dart';
import '../../../service/router/router.dart';
import '../../../service/watch_os_communication/watch_os_communication_service.dart';
import '../../../src/generated/i18n/intl_strings.dart';
import '../../../widget/match_widget/match_list_tile.dart';
import '../../../widget/sliver_helpers.dart';
import '../data/matches_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the current match
    final currentMatchAsync = ref.watch(currentMatchProvider);

    // Watch the saved matches
    final savedMatchesAsync = ref.watch(matchesProvider);

    final loc = IntlStrings.of(context);
    final textTheme = TextTheme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.homeTitle),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0,
          ),
          child: ElevatedButton(
            onPressed: () => context.go(NewMatchScreenRoute.path),
            child: Text(
              loc.startNewMatchButton,
            ),
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: ElevatedButton(
                onPressed: () => WatchOSCommunicationService.instance
                    .sendMessageToWatch({'dsa': 'asd'}),
                child: Text('Send message to watch')),
          ),
          SliverToBoxAdapter(
            child: ElevatedButton(
                onPressed: () =>
                    WatchOSCommunicationService.instance.isWatchReachable(),
                child: Text('Is watch reachable')),
          ),
          SliverToBoxAdapter(
            child: ElevatedButton(
                onPressed: () =>
                    WatchOSCommunicationService.instance.getWatchInfo(),
                child: Text('Get watch info')),
          ),
          SliverHelpers.sliverHeader(loc.currentMatch, textTheme),
          buildCurrentMatch(currentMatchAsync, loc, textTheme),
          SliverHelpers.sliverHeader(loc.recentMatches, textTheme),
          buildRecentMatches(savedMatchesAsync, loc, textTheme, ref),
        ],
      ),
    );
  }

  Widget buildListHeading(String title, TextTheme textTheme) => SliverPadding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 8.0,
        ),
        sliver: SliverToBoxAdapter(
          child: Text(
            title,
            style: textTheme.headlineSmall,
          ),
        ),
      );

  Widget buildCurrentMatch(
    AsyncValue<MatchScore?> currentMatchAsync,
    IntlStrings loc,
    TextTheme textTheme,
  ) =>
      SliverPadding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 8.0,
        ),
        sliver: SliverToBoxAdapter(
          child: currentMatchAsync.whenForListTile(
            data: (match) => match != null
                ? MatchListTile(match: match)
                : Text(
                    loc.noCurrentMatch,
                    style: textTheme.labelSmall,
                  ),
          ),
        ),
      );

  Widget buildRecentMatches(
    AsyncValue<List<MatchScore>> savedMatchesAsync,
    IntlStrings loc,
    TextTheme textTheme,
    WidgetRef ref,
  ) =>
      SliverPadding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
        ),
        sliver: savedMatchesAsync.whenForSliverListView(
          data: (matches) => matches.isEmpty
              ? SliverToBoxAdapter(
                  child: Text(
                    loc.noRecentMatches,
                    style: textTheme.labelSmall,
                  ),
                )
              : SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => MatchListTile(match: matches[index]),
                    childCount: matches.length,
                  ),
                ),
          onRetry: () => ref.invalidate(matchesProvider),
        ),
      );
}
