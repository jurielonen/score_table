import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../model/converters/timestamp_converter.dart';
import '../../model/game_score.dart';
import '../../model/game_winner_status.dart';
import '../../model/match_settings.dart';
import '../../model/set_score.dart';
import '../../model/team.dart';
import '../../model/update_score_action.dart';
import '../service/firebase/firestore_constants.dart';

part 'match_score.freezed.dart';
part 'match_score.g.dart';

/// Represents a complete Padel match with teams and score
@Freezed(toJson: false)
abstract class MatchScore with _$MatchScore {
  const MatchScore._();

  const factory MatchScore({
    required String id,
    required Team team1,
    required Team team2,
    @Default([]) List<SetScore> sets,
    @Default(WinnerStatus.none) WinnerStatus status,
    @TimestampConverter() required DateTime startTime,
    @TimestampConverter() DateTime? endTime,
    String? location,
    required MatchSettings settings,
    // Id of the team currently serving
    required String servingTeamId,
    // Index of the player currently serving (0 or 1)
    @Default(0) int servingPlayerId,
  }) = _MatchScore;

  factory MatchScore.fromJson(Map<String, dynamic> json) =>
      _$MatchScoreFromJson(json);

  /// Factory constructor to create a new match
  static MatchScore create({
    required Team team1,
    required Team team2,
    required MatchSettings settings,
    String? location,
    String? servingTeamId,
  }) {
    final id = FirebaseFirestore.instance
        .collection(FirestoreConstants.matches)
        .doc()
        .id;
    final now = DateTime.now();

    return MatchScore(
      id: id,
      team1: team1,
      team2: team2,
      sets: [
        const SetScore(games: [GameScore()])
      ], // Start with one set and one game
      startTime: now,
      location: location,
      settings: settings,
      servingTeamId: servingTeamId ?? team1.id,
    );
  }

  /// Custom JSON serializer for Timestamp handling
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'team1': team1.toJson(),
      'team2': team2.toJson(),
      'sets': sets.map((set) => set.toJson()).toList(),
      'startTime': Timestamp.fromDate(startTime),
      'endTime': endTime != null ? Timestamp.fromDate(endTime!) : null,
      'location': location,
      'status': status.name,
      'settings': settings.toJson(),
      'servingTeamId': servingTeamId,
      'servingPlayerId': servingPlayerId,
    };
  }

  /// Returns the current set being played
  SetScore? get currentSet {
    return status.isComplete ? null : (sets.isEmpty ? null : sets.last);
  }

  /// Returns the current game being played
  GameScore? get currentGame {
    final currentSet = this.currentSet;
    return currentSet?.currentGame;
  }

  String get setScores {
    return '${sets.where((set) => set.status.isTeam1).length} - ${sets.where((set) => set.status.isTeam2).length}';
  }

  /// Returns the score summary as a string (e.g. "6-4, 3-6, 7-6")
  String getScoreSummary() {
    return sets.map((set) => '${set.team1Games}-${set.team2Games}').join(', ');
  }

  MatchScore addPointToMatch(UpdateScoreAction action) {
    if (status.isComplete) {
      return this;
    }

    final updatedSets = sets.addPointToMatch(
      action,
      settings.goldenPoint,
      settings.gamesPerSet,
    );
    final matchStatus = updatedSets.isComplete(settings.numberOfSets);
    if (updatedSets.every((set) => set.status.isComplete) &&
        !matchStatus.isComplete) {
      updatedSets.add(
        SetScore(
          games: [
            GameScore(),
          ],
        ),
      ); // Start a new set
    }

    return copyWith(
      sets: updatedSets,
      status: matchStatus,
    );
  }

  MatchScore undoLastPoint() {
    final updatedSets = sets.undoLastPoint(
      settings.gamesPerSet,
    );

    return copyWith(
      sets: updatedSets,
      status: updatedSets.isComplete(settings.numberOfSets),
    );
  }
}
