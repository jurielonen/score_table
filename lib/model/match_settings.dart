import 'package:freezed_annotation/freezed_annotation.dart';

import 'match_enums.dart';

part 'match_settings.freezed.dart';
part 'match_settings.g.dart';

abstract class IMatchSettings {
  final MatchSport sport;
  final MatchType type;
  final MatchPointCount pointCount;

  const IMatchSettings.settings({
    required this.sport,
    required this.type,
    required this.pointCount,
  });
}

@freezed
abstract class MatchSettings extends IMatchSettings with _$MatchSettings {
  const MatchSettings._({
    required super.sport,
    required super.type,
    required super.pointCount,
  }) : super.settings();

  const factory MatchSettings({
    required MatchSport sport,
    required MatchType type,
    required MatchPointCount pointCount,
  }) = _MatchSettings;

  factory MatchSettings.fromJson(Map<String, dynamic> json) =>
      _$MatchSettingsFromJson(json);
}
