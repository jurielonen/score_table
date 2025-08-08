import 'package:freezed_annotation/freezed_annotation.dart';

import '../game_winner_status.dart';
import '../setting/count_settings.dart';
import '../update_score_action.dart';
import 'interface_score.dart';

part 'game_score.freezed.dart';
part 'game_score.g.dart';

/// Represents the score of a game within a set in a Padel match
@Freezed(toJson: true)
abstract class GameScore extends IScore with _$GameScore {
  const GameScore._({
    required super.actions,
    super.status,
    super.isTiebreak,
  }) : super.create();

  const factory GameScore({
    @Default([]) List<UpdateScoreAction> actions,
    @Default(WinnerStatus.none) WinnerStatus status,
    @Default(false) bool isTiebreak,
  }) = _GameScore;

  factory GameScore.fromJson(Map<String, dynamic> json) =>
      _$GameScoreFromJson(json);

  // needed for the freezed generator to work correctly
  List<UpdateScoreAction> get _actions => actions;

  @override
  String getTeam1PointsDisplay() {
    return _pointsToDisplay(actions.firstTeamScore, actions.secondTeamScore);
  }

  @override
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

  @override
  GameScore addPoint(SetCountSettings settings, UpdateScoreAction action) {
    if (status != WinnerStatus.none) {
      return this;
    }
    final newActions = List<UpdateScoreAction>.from([...actions, action]);

    return copyWith(
      actions: newActions,
      status: newActions.isComplete(
        isTiebreak ? settings.tiebreakPoints : 4,
        settings.goldenPoint,
      ),
    );
  }

  @override
  GameScore undoLastPoint(SetCountSettings settings) {
    if (actions.isEmpty) {
      return this; // No actions to undo
    }

    final updatedActions = List<UpdateScoreAction>.from(actions);
    updatedActions.removeLast();

    return copyWith(
      actions: updatedActions,
      status: updatedActions.isComplete(
        isTiebreak ? settings.tiebreakPoints : 4,
        settings.goldenPoint,
      ),
    );
  }

  @override
  WinnerStatus isComplete(SetCountSettings settings) {
    return actions.isComplete(
      isTiebreak ? settings.tiebreakPoints : 4,
      settings.goldenPoint,
    );
  }
}

extension GameScoreListExtension on List<GameScore> {
  WinnerStatus gameScoresIsComplete(int gamesPerSet) {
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
