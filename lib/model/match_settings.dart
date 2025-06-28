import 'package:freezed_annotation/freezed_annotation.dart';

import 'match_enums.dart';

part 'match_settings.freezed.dart';
part 'match_settings.g.dart';

/// Match settings for a Padel match
@freezed
abstract class MatchSettings with _$MatchSettings {
  const factory MatchSettings({
    required MatchSport sport,
    required MatchType type,
    @Default(3) int numberOfSets,
    @Default(6) int gamesPerSet,
    // Whether the final set is a tiebreak
    @Default(true) bool finalSetTiebreak,
    // Points needed to win a tiebreak (usually 7)
    @Default(7) int tiebreakPoints,
    // Whether to use golden point (no advantage)
    @Default(false) bool goldenPoint,
  }) = _MatchSettings;

  factory MatchSettings.fromJson(Map<String, dynamic> json) =>
      _$MatchSettingsFromJson(json);
}
