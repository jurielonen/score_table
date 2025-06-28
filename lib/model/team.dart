import 'package:freezed_annotation/freezed_annotation.dart';

import 'player.dart';

part 'team.freezed.dart';
part 'team.g.dart';

/// Represents a team in a Padel match (typically 2 players per team)
@Freezed(toJson: false)
abstract class Team with _$Team {
  const Team._();
  const factory Team({
    required String id,
    required String name,
    required List<Player> players,
  }) = _Team;

  factory Team.fromJson(Map<String, dynamic> json) => _$TeamFromJson(json);

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'players': players.map((player) => player.toJson()).toList(),
    };
  }

  String get displayName {
    return players.map((p) => p.name).join(', ');
  }
}
