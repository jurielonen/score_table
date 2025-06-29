import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import '../../model/match_score.dart';
import '../pressable_container.dart';
import 'set_score_tile.dart';

class SliverSetScoreList extends StatelessWidget {
  final MatchScore match;
  const SliverSetScoreList({
    super.key,
    required this.match,
  });

  @override
  Widget build(BuildContext context) {
    return SliverList.list(
      children: match.sets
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
                      'Set ${index + 1}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Expanded(
                      child: SetScoreTile(
                        team1: match.team1,
                        team2: match.team2,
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
