import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../feature/home/home_screen.dart';

part 'router.g.dart';

@TypedGoRoute<HomeScreenRoute>(path: HomeScreenRoute.path, routes: [])
@immutable
class HomeScreenRoute extends GoRouteData {
  static const String path = '/';
  const HomeScreenRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const HomeScreen();
  }
}
