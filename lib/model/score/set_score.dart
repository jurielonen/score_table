import 'package:freezed_annotation/freezed_annotation.dart';

import '../game_winner_status.dart';
import '../setting/count_settings.dart';
import '../update_score_action.dart';
import 'game_score.dart';
import 'interface_score.dart';

part 'set_score.freezed.dart';
part 'set_score.g.dart';

/// Represents the score of a set in a Padel match
@Freezed(toJson: false)
abstract class SetScore with _$SetScore {
  const SetScore._();

  const factory SetScore({
    @Default([]) List<GameScore> games,
    @Default(WinnerStatus.none) WinnerStatus status,
  }) = _SetScore;

  factory SetScore.fromJson(Map<String, dynamic> json) =>
      _$SetScoreFromJson(json);

  /// Returns the current game being played
  GameScore? get currentGame {
    return status.isComplete ? null : (games.isEmpty ? null : games.last);
  }

  int get team1Games => games.team1GameWins;
  int get team2Games => games.team2GameWins;

  Map<String, dynamic> toJson() {
    return {
      'games': games.map((game) => game.toJson()).toList(),
      'status': status.name,
    };
  }

  SetScore addPointToMatch(
    SetCountSettings settings,
    UpdateScoreAction action,
  ) {
    if (status.isComplete) {
      return this;
    }

    final updatedGames = games.addPointToMatch<GameScore>(settings, action) ??
        [
          GameScore(
            actions: [action],
          )
        ];
    final setStatus = updatedGames.isComplete(settings.gamesPerSet);

    if (updatedGames
        .every((game) => game.status.isComplete && !setStatus.isComplete)) {
      updatedGames.add(GameScore());
    }

    return copyWith(
      games: updatedGames,
      status: setStatus,
    );
  }

  SetScore undoLastPoint(
    SetCountSettings settings,
  ) {
    final updatedGames = games.undoLastPoint<GameScore>(settings);

    return copyWith(
      games: updatedGames,
      status: updatedGames.isComplete(settings.gamesPerSet),
    );
  }
}

extension SetScoreListExtension on List<SetScore> {
  List<SetScore> addPointToMatch(
    SetCountSettings settings,
    UpdateScoreAction action,
  ) {
    if (isEmpty) {
      return [
        SetScore(
          games: [
            GameScore(
              actions: [action],
            ),
          ],
        ),
      ];
    }

    List<SetScore> setCopy = List<SetScore>.from(this);

    final lastSet = setCopy.removeLast();
    final updatedSet = lastSet.addPointToMatch(
      settings,
      action,
    );

    return [
      ...setCopy,
      updatedSet,
    ];
  }

  List<SetScore> undoLastPoint(
    SetCountSettings settings,
  ) {
    if (isEmpty) return [];

    List<SetScore> setCopy = List<SetScore>.from(this);
    final lastSet = setCopy.removeLast();

    if (lastSet.games.isEmpty) {
      return setCopy.undoLastPoint(settings);
    }

    final updatedSet = lastSet.undoLastPoint(settings);

    return [
      ...setCopy,
      updatedSet,
    ];
  }

  WinnerStatus isComplete(int numberOfSets) {
    if (isEmpty) return WinnerStatus.none;

    int team1Sets = where((set) => set.status.isTeam1).length;
    int team2Sets = where((set) => set.status.isTeam2).length;

    if (team1Sets + team2Sets >= numberOfSets) {
      return team1Sets > team2Sets ? WinnerStatus.team1 : WinnerStatus.team2;
    }

    return WinnerStatus.none;
  }
}
