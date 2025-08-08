import 'package:freezed_annotation/freezed_annotation.dart';

import '../game_winner_status.dart';
import '../score/game_score.dart';
import '../score/set_score.dart';
import '../setting/count_settings.dart';
import '../update_score_action.dart';
import 'interface_match_counting.dart';

part 'set_counting.freezed.dart';
part 'set_counting.g.dart';

@Freezed(toJson: false)
abstract class SetMatchCounting extends ISetMatchCounting
    with _$SetMatchCounting {
  const SetMatchCounting._({
    required super.settings,
    super.status,
  }) : super.set();

  const factory SetMatchCounting({
    @Default([
      SetScore(games: [GameScore()])
    ])
    List<SetScore> sets,
    required SetCountSettings settings,
    @Default(WinnerStatus.none) WinnerStatus status,
    @Default(IMatchCounting.setsType) String type,
  }) = MatchSets;

  factory SetMatchCounting.fromJson(Map<String, dynamic> json) =>
      _$SetMatchCountingFromJson(json);

  @override
  Map<String, dynamic> toJson() => {
        'status': status.name,
        'settings': settings.toJson(),
        'sets': sets.map((set) => set.toJson()).toList(),
        'type': type,
      };

  @override
  IMatchCounting addPointToMatch(UpdateScoreAction action) {
    final updatedSets = sets.addPointToMatch(
      settings,
      action,
    );

    final matchStatus = updatedSets.isComplete(settings.numberOfSets);

    // Start a new set if all sets are complete and the match is not complete
    if (updatedSets.every((set) => set.status.isComplete) &&
        !matchStatus.isComplete) {
      updatedSets.add(
        SetScore(
          games: [
            GameScore(),
          ],
        ),
      );
    }

    return copyWith(
      sets: updatedSets,
      status: matchStatus,
      settings: settings,
    );
  }

  @override
  String getScoreSummary() =>
      sets.map((set) => '${set.team1Games}-${set.team2Games}').join(', ');

  @override
  IMatchCounting undoLastPoint() {
    final updatedSets = sets.undoLastPoint(
      settings,
    );

    return copyWith(
      sets: updatedSets,
      status: updatedSets.isComplete(settings.numberOfSets),
    );
  }

  @override
  SetScore? get currentSet {
    return status.isComplete ? null : (sets.isEmpty ? null : sets.last);
  }

  @override
  GameScore? get currentScore {
    final currentSet = this.currentSet;
    return currentSet?.currentGame;
  }

  @override
  String get setScores {
    return '${sets.where((set) => set.status.isTeam1).length} - ${sets.where((set) => set.status.isTeam2).length}';
  }

  @override
  String get scores => setScores;
}
