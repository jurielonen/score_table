import '../game_winner_status.dart';
import '../setting/interface_count_settings.dart';
import '../update_score_action.dart';
import 'game_score.dart';
import 'point_score.dart';

abstract class IScore {
  final List<UpdateScoreAction> actions;
  final WinnerStatus status;
  final bool isTiebreak;

  const IScore.create({
    required this.actions,
    this.status = WinnerStatus.none,
    this.isTiebreak = false,
  });

  String getTeam1PointsDisplay();
  String getTeam2PointsDisplay();
  WinnerStatus isComplete(covariant ICountSettings settings);
  IScore addPoint(covariant ICountSettings settings, UpdateScoreAction action);
  IScore undoLastPoint(covariant ICountSettings settings);
}

extension IScoreListExtension on List<IScore> {
  List<T>? addPointToMatch<T extends IScore>(
      ICountSettings settings, UpdateScoreAction action) {
    if (isEmpty) {
      return null;
    }

    List<T> scoresCopy = List<T>.from(this);

    final lastScore = scoresCopy.removeLast();
    final updatedScore = lastScore.addPoint(settings, action);
    return [
      ...scoresCopy,
      updatedScore as T,
    ];
  }

  List<T> undoLastPoint<T extends IScore>(ICountSettings settings) {
    if (isEmpty) return [];

    List<T> scoresCopy = List<T>.from(this);
    final lastScore = scoresCopy.removeLast();

    if (lastScore.actions.isEmpty) {
      return scoresCopy.undoLastPoint(settings); // No actions to undo
    }

    return [
      ...scoresCopy,
      lastScore.undoLastPoint(settings) as T,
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
    if (this is List<GameScore>) {
      return (this as List<GameScore>).gameScoresIsComplete(gamesPerSet);
    } else if (this is List<PointScore>) {
      return (this as List<PointScore>).pointScoresIsComplete(gamesPerSet);
    }

    throw UnimplementedError(
      'isComplete is not implemented for this type of IScore list ($runtimeType)',
    );
  }
}
