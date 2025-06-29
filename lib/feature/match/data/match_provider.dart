import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../model/match_score.dart';
import '../../../model/update_score_action.dart';
import '../../../service/firebase/firestore_constants.dart';

part 'match_provider.g.dart';

@riverpod
class MatchNotifier extends _$MatchNotifier {
  DocumentReference<Map<String, dynamic>> get _doc => FirebaseFirestore.instance
      .collection(FirestoreConstants.matches)
      .doc(matchId);

  @override
  Stream<MatchScore> build(String matchId) {
    return _doc.snapshots().map(
          (snapshot) => MatchScore.fromJson(
            snapshot.data()!,
          ),
        );
  }

  Future<void> addPoint(UpdateScoreAction action) async {
    try {
      final match = state.valueOrNull;
      if (match == null) return;

      final updatedMatch = match.addPointToMatch(action);
      await _doc.update(updatedMatch.toJson());
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> undoLastPoint() async {
    try {
      final match = state.valueOrNull;
      if (match == null) return;
      final updatedMatch = match.undoLastPoint();

      await _doc.update(updatedMatch.toJson());
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }
}
