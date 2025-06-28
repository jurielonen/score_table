import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../model/match_score.dart';
import '../../../service/firebase/firestore_constants.dart';

part 'matches_provider.g.dart';

@riverpod
Stream<List<MatchScore>> matches(Ref ref) {
  try {
    return FirebaseFirestore.instance
        .collection(FirestoreConstants.matches)
        .orderBy(FirestoreConstants.startTime, descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => MatchScore.fromJson(doc.data()))
            .toList());
  } catch (e, st) {
    log('Error fetching matches', error: e, stackTrace: st);
    rethrow;
  }
}

@riverpod
Future<MatchScore?> currentMatch(Ref ref) async {
  final streamMatches = await ref.watch(matchesProvider.future);

  return streamMatches.firstWhereOrNull((match) => !match.status.isComplete);
}
