import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../../model/game_score.dart';
import '../../../model/match_enums.dart';
import '../../../model/match_score.dart';
import '../../../model/match_settings.dart';
import '../../../model/player.dart';
import '../../../model/set_score.dart';
import '../../../model/team.dart';
import '../../../service/firebase/firestore_constants.dart';
import '../../../service/form/form_state.dart';
import '../../home/data/matches_provider.dart';

part 'new_match_controller.g.dart';

@riverpod
class NewMatchController extends _$NewMatchController
    with SubmitFormController<FormBuilderFields?> {
  @override
  SubmitFormState build() => SubmitFormState.initial();

  @protected
  @override
  Future<void> post(FormBuilderFields? data) async {
    final match = createMatch(data);
    await FirebaseFirestore.instance
        .collection(FirestoreConstants.matches)
        .doc(match.id)
        .set(match.toJson());

    ref.invalidate(matchesProvider);
  }

  MatchScore createMatch(FormBuilderFields? data) {
    if (data == null) {
      throw Exception('Form data is null');
    }

    try {
      final settings = MatchSettings(
        type: data['type']!.value as MatchType,
        sport: data['sport']!.value as MatchSport,
      );

      List<Player> players = settings.type.playerFormKeys
          .map(
            (key) => Player(
              id: Uuid().v4(),
              name: data[key]!.value as String,
            ),
          )
          .toList();

      Team team1 = Team(
        id: 'team1',
        name: 'Team 1',
        players: players.sublist(
          0,
          settings.type.teamSize,
        ),
      );
      Team team2 = Team(
        id: 'team2',
        name: 'Team 2',
        players: players.sublist(
          settings.type.teamSize,
          settings.type.teamSize * 2,
        ),
      );

      final id = FirebaseFirestore.instance.collection('matches').doc().id;
      final now = DateTime.now();

      return MatchScore(
        id: id,
        team1: team1,
        team2: team2,
        sets: [
          const SetScore(games: [GameScore()])
        ],
        startTime: now,
        location: null,
        settings: settings,
        servingTeamId: team1.id,
      );
    } catch (e, st) {
      log('Error creating match', error: e, stackTrace: st);
      throw Exception('Failed to create match: $e\n$st');
    }
  }
}
