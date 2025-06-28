import 'package:freezed_annotation/freezed_annotation.dart';

import 'game_score.dart';
import 'game_winner_status.dart';
import 'update_score_action.dart';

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
    UpdateScoreAction action,
    bool goldenPoint,
    int gamesPerSet,
  ) {
    if (status.isComplete) {
      return this;
    }

    final updatedGames = games.addPointToMatch(action, goldenPoint);
    final setStatus = updatedGames.isComplete(gamesPerSet);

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
    int gamesPerSet,
  ) {
    final updatedGames = games.undoLastPoint();

    return copyWith(
      games: updatedGames,
      status: updatedGames.isComplete(gamesPerSet),
    );
  }
}

extension SetScoreListExtension on List<SetScore> {
  List<SetScore> addPointToMatch(
    UpdateScoreAction action,
    bool goldenPoint,
    int gamesPerSet,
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
      action,
      goldenPoint,
      gamesPerSet,
    );

    return [
      ...setCopy,
      updatedSet,
    ];
  }

  List<SetScore> undoLastPoint(
    int gamesPerSet,
  ) {
    if (isEmpty) return [];

    List<SetScore> setCopy = List<SetScore>.from(this);
    final lastSet = setCopy.removeLast();

    if (lastSet.games.isEmpty) {
      return setCopy.undoLastPoint(gamesPerSet);
    }

    final updatedSet = lastSet.undoLastPoint(gamesPerSet);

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
