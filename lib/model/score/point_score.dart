import 'package:freezed_annotation/freezed_annotation.dart';

import '../game_winner_status.dart';
import '../setting/count_settings.dart';
import '../update_score_action.dart';
import 'interface_score.dart';

part 'point_score.freezed.dart';
part 'point_score.g.dart';

/// Represents the score of a game within a set in a Padel match
@Freezed(toJson: true)
abstract class PointScore extends IScore with _$PointScore {
  const PointScore._({
    required super.actions,
    super.status,
    super.isTiebreak,
  }) : super.create();

  const factory PointScore({
    @Default([]) List<UpdateScoreAction> actions,
    @Default(WinnerStatus.none) WinnerStatus status,
    @Default(false) bool isTiebreak,
  }) = _PointScore;

  factory PointScore.fromJson(Map<String, dynamic> json) =>
      _$PointScoreFromJson(json);

  // needed for the freezed generator to work correctly
  List<UpdateScoreAction> get _actions => actions;

  @override
  String getTeam1PointsDisplay() {
    return actions.firstTeamScore.toString();
  }

  @override
  String getTeam2PointsDisplay() {
    return actions.secondTeamScore.toString();
  }

  @override
  PointScore addPoint(
    PointCountSettings settings,
    UpdateScoreAction action,
  ) {
    if (status != WinnerStatus.none) {
      return this;
    }

    final newActions = List<UpdateScoreAction>.from([...actions, action]);

    return copyWith(
      actions: newActions,
      status: newActions.isComplete(
        settings.pointsPerGame,
        settings.goldenPoint,
      ),
    );
  }

  @override
  IScore undoLastPoint(PointCountSettings settings) {
    if (actions.isEmpty) {
      return this; // No actions to undo
    }

    final updatedActions = List<UpdateScoreAction>.from(actions);
    updatedActions.removeLast();

    return copyWith(
      actions: updatedActions,
      status: updatedActions.isComplete(
        settings.pointsPerGame,
        settings.goldenPoint,
      ),
    );
  }

  @override
  WinnerStatus isComplete(PointCountSettings settings) {
    return actions.isComplete(settings.pointsPerGame, settings.goldenPoint);
  }
}

extension PointScoreListExtension on List<PointScore> {
  WinnerStatus pointScoresIsComplete(int numberOfGames) {
    final numberOfGamesCompleted = team1GameWins + team2GameWins;
    if (numberOfGames == numberOfGamesCompleted) {
      return team1GameWins > team2GameWins
          ? WinnerStatus.team1
          : WinnerStatus.team2;
    } else if (hasTiebreak) {
      return firstWhere((element) => element.isTiebreak).status;
    }
    return WinnerStatus.none;
  }
}
