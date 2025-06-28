import 'game_winner_status.dart';

enum UpdateScoreAction {
  addPointToFirstTeam,
  addPointToSecondTeam;

  int get firstTeamScoreUpdate => switch (this) {
        addPointToFirstTeam => 1,
        addPointToSecondTeam => 0,
      };

  int get secondTeamScoreUpdate => switch (this) {
        addPointToFirstTeam => 0,
        addPointToSecondTeam => 1,
      };
}

extension UpdateScoreActionListExt on List<UpdateScoreAction> {
  int get firstTeamScore => fold(
        0,
        (previousValue, element) =>
            previousValue + element.firstTeamScoreUpdate,
      );

  int get secondTeamScore => fold(
        0,
        (previousValue, element) =>
            previousValue + element.secondTeamScoreUpdate,
      );

  WinnerStatus isComplete(bool goldenPoint, bool isTieBreak) {
    int scoreToWin = isTieBreak ? 7 : 4;
    if ((firstTeamScore >= scoreToWin || secondTeamScore >= scoreToWin) &&
        ((firstTeamScore - secondTeamScore).abs() >= (goldenPoint ? 1 : 2))) {
      return firstTeamScore > secondTeamScore
          ? WinnerStatus.team1
          : WinnerStatus.team2;
    }

    return WinnerStatus.none;
  }
}
