import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../model/converters/timestamp_converter.dart';
import '../../model/game_winner_status.dart';
import '../../model/match_settings.dart';
import '../../model/team.dart';
import '../../model/update_score_action.dart';
import '../service/firebase/firestore_constants.dart';
import 'converters/match_counting_converter.dart';
import 'counting/interface_match_counting.dart';
import 'setting/count_settings.dart';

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
    @Default(WinnerStatus.none) WinnerStatus status,
    @TimestampConverter() required DateTime startTime,
    @TimestampConverter() DateTime? endTime,
    String? location,
    required MatchSettings settings,
    @IMatchCountingConverter() required IMatchCounting counting,
  }) = _MatchScore;

  factory MatchScore.fromJson(Map<String, dynamic> json) =>
      _$MatchScoreFromJson(json);

  /// Factory constructor to create a new match
  static MatchScore create({
    required Team team1,
    required Team team2,
    required MatchSettings settings,
    required CountSettings counting,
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
      startTime: now,
      location: location,
      settings: settings,
      counting: counting.createMatchCounting(),
    );
  }

  /// Custom JSON serializer for Timestamp handling
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'team1': team1.toJson(),
      'team2': team2.toJson(),
      'startTime': Timestamp.fromDate(startTime),
      'endTime': endTime != null ? Timestamp.fromDate(endTime!) : null,
      'location': location,
      'status': status.name,
      'settings': settings.toJson(),
      'counting': counting.toJson(),
    };
  }

  /// Returns the score summary as a string (e.g. "6-4, 3-6, 7-6")
  String getScoreSummary() => counting.getScoreSummary();

  MatchScore addPointToMatch(UpdateScoreAction action) {
    if (status.isComplete) {
      return this;
    }

    return copyWith(
      counting: counting.addPointToMatch(action),
    );
  }

  MatchScore undoLastPoint() => copyWith(
        counting: counting.undoLastPoint(),
      );
}
