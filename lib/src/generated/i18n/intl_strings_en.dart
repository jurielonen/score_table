// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'intl_strings.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class IntlStringsEn extends IntlStrings {
  IntlStringsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Score table';

  @override
  String get homeTitle => 'Matches';

  @override
  String get currentMatch => 'Current Match';

  @override
  String get noCurrentMatch => 'No current match';

  @override
  String get recentMatches => 'Recent Matches';

  @override
  String get noRecentMatches => 'No recent matches';

  @override
  String versus(String team1, String team2) {
    return '$team1 vs. $team2';
  }

  @override
  String matchDate(DateTime date) {
    final intl.DateFormat dateDateFormat =
        intl.DateFormat('MMM d, yyyy - HH:mm', localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String get startNewMatchButton => 'Start New Match';

  @override
  String get errorOccurred => 'An error occurred';

  @override
  String get tryAgain => 'Try again';

  @override
  String get newMatchTitle => 'New Match';

  @override
  String get newMatchSportTitle => 'Sport';

  @override
  String get newMatchTypeTitle => 'Type';

  @override
  String get newMatchPlayers => 'Players';

  @override
  String get newMatchPointCountTitle => 'Point count';

  @override
  String get newMatchStartMatchButton => 'Start Match';

  @override
  String get padel => 'Padel';

  @override
  String get tennis => 'Tennis';

  @override
  String get badminton => 'Badminton';

  @override
  String get singles => 'Singles';

  @override
  String get doubles => 'Doubles';

  @override
  String get team1 => 'Team 1';

  @override
  String get team2 => 'Team 2';

  @override
  String get player1 => 'Player 1';

  @override
  String get player2 => 'Player 2';

  @override
  String get player3 => 'Player 3';

  @override
  String get player4 => 'Player 4';

  @override
  String get newMatchBackendError =>
      'An error occurred while creating the match. Please try again later.';

  @override
  String get matchTitle => 'Match';

  @override
  String get matchErrorLoading =>
      'An error occurred while loading the match. Please try again later.';

  @override
  String get matchDetailsTitle => 'Match Details';

  @override
  String get currentGame => 'Current Game';

  @override
  String get score => 'Score';

  @override
  String matchPointButton(String teamName) {
    return '$teamName point';
  }

  @override
  String get matchUndoLastPointButton => 'Undo last point';

  @override
  String get currentSet => 'Current Set';

  @override
  String get sets => 'Sets';

  @override
  String get americano => 'Americano';

  @override
  String get points => 'Points';

  @override
  String setNumber(int number) {
    return 'Set $number';
  }

  @override
  String gameNumber(int number) {
    return 'Game $number';
  }

  @override
  String get noCurrentScores => 'No active scores';

  @override
  String get newMatchNumberOfGamesTitle => 'Number of Games';

  @override
  String get newMatchPointsPerGameTitle => 'Points per Game';

  @override
  String get newMatchNumberOfSetsTitle => 'Number of Sets';

  @override
  String get newMatchGamesPerSetTitle => 'Games per Set';

  @override
  String get newMatchFinalSetTiebreakTitle => 'Final Set Tiebreak';

  @override
  String get newMatchTiebreakPointsTitle => 'Tiebreak Points';

  @override
  String get newMatchGoldenPointTitle => 'Golden Point';
}
