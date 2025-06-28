enum WinnerStatus {
  none,
  team1,
  team2;

  bool get isComplete => this != WinnerStatus.none;

  bool get isTeam1 => this == WinnerStatus.team1;
  bool get isTeam2 => this == WinnerStatus.team2;
}
