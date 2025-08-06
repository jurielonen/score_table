import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../feature/home/presentation/home_screen.dart';
import '../../feature/match/presentation/match_screen.dart';
import '../../feature/new_match/presentation/new_match_screen.dart';

part 'router.g.dart';

@TypedGoRoute<HomeScreenRoute>(
    path: HomeScreenRoute.path,
    name: HomeScreenRoute.name,
    routes: [
      TypedGoRoute<NewMatchScreenRoute>(
        path: NewMatchScreenRoute.path,
        name: NewMatchScreenRoute.name,
      ),
      TypedGoRoute<MatchScreenRoute>(
        path: MatchScreenRoute.path,
        name: MatchScreenRoute.name,
      )
    ])
@immutable
class HomeScreenRoute extends GoRouteData with _$HomeScreenRoute {
  static const String path = '/';
  static const String name = 'HOME';
  const HomeScreenRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const HomeScreen();
  }
}

@immutable
class NewMatchScreenRoute extends GoRouteData with _$NewMatchScreenRoute {
  static const String path = '/new-match';
  static const String name = 'NEW-MATCH';
  const NewMatchScreenRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const NewMatchScreen();
  }
}

@immutable
class MatchScreenRoute extends GoRouteData with _$MatchScreenRoute {
  static const String path = '/match/:matchId';
  static const String name = 'MATCH';

  final String matchId;
  const MatchScreenRoute({
    required this.matchId,
  });

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return MatchScreen(matchId: matchId);
  }
}
