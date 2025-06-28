import 'package:freezed_annotation/freezed_annotation.dart';

import 'game_winner_status.dart';
import 'update_score_action.dart';

part 'game_score.freezed.dart';
part 'game_score.g.dart';

/// Represents the score of a game within a set in a Padel match
@Freezed(toJson: true)
abstract class GameScore with _$GameScore {
  const GameScore._();

  const factory GameScore({
    @Default([]) List<UpdateScoreAction> actions,
    @Default(WinnerStatus.none) WinnerStatus status,
    @Default(false) bool isTiebreak,
  }) = _GameScore;

  factory GameScore.fromJson(Map<String, dynamic> json) =>
      _$GameScoreFromJson(json);

  String getTeam1PointsDisplay() {
    return _pointsToDisplay(actions.firstTeamScore, actions.secondTeamScore);
  }

  String getTeam2PointsDisplay() {
    return _pointsToDisplay(actions.secondTeamScore, actions.firstTeamScore);
  }

  /// Converts numerical points to Padel score representation
  String _pointsToDisplay(int points, int opponentPoints) {
    switch (points) {
      case 0:
        return '0';
      case 1:
        return '15';
      case 2:
        return '30';
      case 3:
        return '40';
      default:
        if (points >= 3 && opponentPoints >= 3) {
          if (points == opponentPoints) {
            return '40';
          } else if (points > opponentPoints) {
            return 'Adv';
          } else {
            return '40';
          }
        }

        return '40';
    }
  }

  GameScore addPoint(UpdateScoreAction action, bool goldenPoint) {
    if (status != WinnerStatus.none) {
      return this;
    }
    final newActions = List<UpdateScoreAction>.from([...actions, action]);

    return copyWith(
      actions: newActions,
      status: newActions.isComplete(
        goldenPoint,
        isTiebreak,
      ),
    );
  }

  GameScore undoLastPoint() {
    if (actions.isEmpty) {
      return this; // No actions to undo
    }

    final updatedActions = List<UpdateScoreAction>.from(actions);
    updatedActions.removeLast();

    return copyWith(
      actions: updatedActions,
      status: updatedActions.isComplete(
        false, // Golden point is not relevant for undo
        isTiebreak,
      ),
    );
  }
}

extension GameScoreListExtension on List<GameScore> {
  List<GameScore> addPointToMatch(UpdateScoreAction action, bool goldenPoint) {
    if (isEmpty) {
      return [
        GameScore(
          actions: [action],
        )
      ];
    }

    List<GameScore> gamesCopy = List<GameScore>.from(this);

    final lastGame = gamesCopy.removeLast();
    final updatedGame = lastGame.addPoint(action, goldenPoint);
    return [
      ...gamesCopy,
      updatedGame,
    ];
  }

  List<GameScore> undoLastPoint() {
    if (isEmpty) return [];

    List<GameScore> gamesCopy = List<GameScore>.from(this);
    final lastGame = gamesCopy.removeLast();

    if (lastGame.actions.isEmpty) {
      return gamesCopy.undoLastPoint(); // No actions to undo
    }

    return [
      ...gamesCopy,
      lastGame.undoLastPoint(),
    ];
  }

  int get team1GameWins {
    return where((element) => element.status.isTeam1).length;
  }

  int get team2GameWins {
    return where((element) => element.status.isTeam2).length;
  }

  bool get hasTiebreak {
    return any((element) => element.isTiebreak);
  }

  WinnerStatus isComplete(int gamesPerSet) {
    if ((team1GameWins >= gamesPerSet || team2GameWins >= gamesPerSet) &&
        (team1GameWins - team2GameWins).abs() >= 2) {
      return team1GameWins > team2GameWins
          ? WinnerStatus.team1
          : WinnerStatus.team2;
    } else if (hasTiebreak) {
      return firstWhere((element) => element.isTiebreak).status;
    }
    return WinnerStatus.none;
  }
}
