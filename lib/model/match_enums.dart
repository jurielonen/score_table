import 'package:flutter/material.dart';

import '../src/generated/i18n/intl_strings.dart';
import '../widget/custom_choice_chip.dart';

enum MatchSport implements ChipItem {
  padel,
  tennis,
  badminton;

  @override
  Widget getChip(IntlStrings loc) => Text(getTooltip(loc));

  @override
  String getTooltip(IntlStrings loc) => switch (this) {
        padel => loc.padel,
        tennis => loc.tennis,
        badminton => loc.badminton,
      };

  bool get showsMatchPointCount => [padel, tennis].contains(this);
}

enum MatchType implements ChipItem {
  singles,
  doubles;

  @override
  Widget getChip(IntlStrings loc) => Text(getTooltip(loc));

  @override
  String getTooltip(IntlStrings loc) => switch (this) {
        singles => loc.singles,
        doubles => loc.doubles,
      };

  List<String> get playerFormKeys => switch (this) {
        singles => ['player1', 'player2'],
        doubles => ['player1', 'player2', 'player3', 'player4'],
      };

  String playerFormLabel(String key, IntlStrings loc) {
    final playerLabel = switch (key) {
      'player1' => loc.player1,
      'player2' => loc.player2,
      'player3' => loc.player3,
      'player4' => loc.player4,
      _ => throw ArgumentError('Invalid player key: $key'),
    };

    return getTeamLabel(key, loc) + playerLabel;
  }

  String getTeamLabel(String key, IntlStrings loc) {
    if (this == singles) {
      return '';
    }
    switch (key) {
      case 'player1':
      case 'player2':
        return '${loc.team1} ';
      case 'player3':
      case 'player4':
        return '${loc.team2} ';
      default:
        throw ArgumentError('Invalid player key: $key');
    }
  }

  int get teamSize => switch (this) {
        singles => 1,
        doubles => 2,
      };
}

enum MatchPointCount implements ChipItem {
  points,
  americano,
  sets;

  @override
  Widget getChip(IntlStrings loc) => Text(getTooltip(loc));

  @override
  String getTooltip(IntlStrings loc) => switch (this) {
        points => loc.points,
        americano => loc.americano,
        sets => loc.sets,
      };

  List<PointSettingsType> get countFormKeys => switch (this) {
        points || americano => PointSettingsType.pointSettings,
        sets => PointSettingsType.setSettings,
      };
}

enum PointSettingsType {
  numberOfGames,
  pointsPerGame,
  numberOfSets,
  gamesPerSet,
  finalSetTiebreak,
  tiebreakPoints,
  goldenPoint;

  static List<PointSettingsType> get pointSettings => [
        pointsPerGame,
        numberOfGames,
        goldenPoint,
      ];

  static List<PointSettingsType> get setSettings => [
        gamesPerSet,
        numberOfSets,
        finalSetTiebreak,
        tiebreakPoints,
        goldenPoint,
      ];

  String getTitle(IntlStrings loc) => switch (this) {
        numberOfGames => loc.newMatchNumberOfGamesTitle,
        pointsPerGame => loc.newMatchPointsPerGameTitle,
        numberOfSets => loc.newMatchNumberOfSetsTitle,
        gamesPerSet => loc.newMatchGamesPerSetTitle,
        finalSetTiebreak => loc.newMatchFinalSetTiebreakTitle,
        tiebreakPoints => loc.newMatchTiebreakPointsTitle,
        goldenPoint => loc.newMatchGoldenPointTitle,
      };
}
