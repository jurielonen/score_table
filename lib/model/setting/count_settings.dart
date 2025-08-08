import 'package:freezed_annotation/freezed_annotation.dart';

import 'interface_count_settings.dart';

part 'count_settings.freezed.dart';
part 'count_settings.g.dart';

@freezed
abstract class CountSettings extends ICountSettings with _$CountSettings {
  const CountSettings._({
    required super.goldenPoint,
    required super.type,
  }) : super.settings();

  const factory CountSettings.sets({
    @Default(3) int numberOfSets,
    @Default(6) int gamesPerSet,
    @Default(true) bool finalSetTiebreak,
    @Default(7) int tiebreakPoints,
    @Default(false) bool goldenPoint,
    @Default(ICountSettings.setsType) String type,
  }) = SetCountSettings;

  const factory CountSettings.points({
    @Default(3) int numberOfGames,
    @Default(21) int pointsPerGame,
    @Default(false) bool goldenPoint,
    @Default(ICountSettings.pointsType) String type,
  }) = PointCountSettings;

  factory CountSettings.fromJson(Map<String, dynamic> json) =>
      _$CountSettingsFromJson(json);
}
