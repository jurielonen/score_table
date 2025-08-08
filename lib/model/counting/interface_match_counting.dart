import '../converters/count_settings_converter.dart';
import '../game_winner_status.dart';
import '../score/game_score.dart';
import '../score/interface_score.dart';
import '../score/point_score.dart';
import '../score/set_score.dart';
import '../setting/count_settings.dart';
import '../update_score_action.dart';

abstract class IMatchCounting {
  static const String setsType = 'sets_counting',
      pointsType = 'points_counting';

  CountSettings get settings;
  final WinnerStatus status;

  const IMatchCounting({this.status = WinnerStatus.none});

  /// Converts the counting to a JSON representation
  Map<String, dynamic> toJson();

  /// Returns the score summary as a string (e.g. "6-4, 3-6, 7-6")
  String getScoreSummary();

  /// Adds a point to the match based on the provided action
  IMatchCounting addPointToMatch(UpdateScoreAction action);

  /// Removes last point from the match
  IMatchCounting undoLastPoint();

  /// Returns UI-friendly string representation of the match score
  String get scores;

  /// Returns the object that is used to currently count points in the match
  IScore? get currentScore;
}

abstract class ISetMatchCounting extends IMatchCounting {
  @override
  final SetCountSettings settings;

  const ISetMatchCounting.set({
    super.status,
    @SetCountConverter() required this.settings,
  });

  /// Returns results of the match as a string (e.g. "6-4, 3-6, 7-6")
  String get setScores;

  @override
  GameScore? get currentScore;

  /// Returns the current set being played
  SetScore? get currentSet;
}

abstract class IPointMatchCounting extends IMatchCounting {
  @override
  final PointCountSettings settings;

  const IPointMatchCounting.point({
    super.status,
    required this.settings,
  });

  @override
  PointScore? get currentScore;
}
