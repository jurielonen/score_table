import 'package:freezed_annotation/freezed_annotation.dart';

import '../game_winner_status.dart';
import '../score/interface_score.dart';
import '../score/point_score.dart';
import '../setting/count_settings.dart';
import '../update_score_action.dart';
import 'interface_match_counting.dart';

part 'point_counting.freezed.dart';
part 'point_counting.g.dart';

@Freezed(toJson: false)
abstract class PointMatchCounting extends IPointMatchCounting
    with _$PointMatchCounting {
  const PointMatchCounting._({
    required super.settings,
    super.status,
  }) : super.point();

  const factory PointMatchCounting({
    @Default([PointScore()]) List<PointScore> games,
    required PointCountSettings settings,
    @Default(WinnerStatus.none) WinnerStatus status,
    @Default(IMatchCounting.pointsType) String type,
  }) = MatchPoints;

  factory PointMatchCounting.fromJson(Map<String, dynamic> json) =>
      _$PointMatchCountingFromJson(json);

  @override
  Map<String, dynamic> toJson() => {
        'status': status.name,
        'settings': settings.toJson(),
        'games': games.map((game) => game.toJson()).toList(),
        'type': type,
      };

  @override
  IMatchCounting addPointToMatch(UpdateScoreAction action) {
    final updatedGames = games.addPointToMatch<PointScore>(
          settings,
          action,
        ) ??
        [
          PointScore(
            actions: [action],
          )
        ];

    final matchStatus = updatedGames.isComplete(settings.numberOfGames);

    if (updatedGames
        .every((game) => game.status.isComplete && !matchStatus.isComplete)) {
      updatedGames.add(PointScore());
    }

    return copyWith(
      games: updatedGames,
      status: matchStatus,
    );
  }

  @override
  String getScoreSummary() => games
      .map((game) =>
          '${game.actions.firstTeamScore} - ${game.actions.secondTeamScore}')
      .join(', ');

  @override
  IMatchCounting undoLastPoint() {
    final updatedGames = games.undoLastPoint<PointScore>(settings);

    return copyWith(
      games: updatedGames,
      status: updatedGames.isComplete(settings.numberOfGames),
    );
  }

  @override
  PointScore? get currentScore =>
      status.isComplete ? null : (games.isEmpty ? null : games.last);

  @override
  String get scores =>
      '${games.where((game) => game.status.isTeam1).length} - ${games.where((game) => game.status.isTeam2).length}';
}
