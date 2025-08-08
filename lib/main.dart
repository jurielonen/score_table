import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'firebase_options.dart';
import 'riverpod_observer.dart';
import 'service/router/router.dart';
import 'src/generated/i18n/intl_strings.dart';
import 'theme/app_color.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final router = GoRouter(
    routes: $appRoutes,
    initialLocation: HomeScreenRoute.path,
  );

  runApp(
    ProviderScope(
      observers: [
        RiverpodObserver(),
      ],
      child: MaterialApp(
        home: MyApp(
          goRouter: router,
        ),
      ),
    ),
  );
}

class MyApp extends ConsumerWidget {
  final GoRouter goRouter;
  const MyApp({
    super.key,
    required this.goRouter,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      routerConfig: goRouter,
      onGenerateTitle: (context) => IntlStrings.of(context).appName,
      localizationsDelegates: IntlStrings.localizationsDelegates,
      supportedLocales: IntlStrings.supportedLocales,
      theme: AppTheme.theme(),
      darkTheme: AppTheme.theme(
        colorScheme: AppColor.darkScheme,
      ),
    );
  }
}
