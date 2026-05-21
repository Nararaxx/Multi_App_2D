import 'package:base_2d3d_kit/core/router/app_router.dart';
import 'package:base_2d3d_kit/core/storage/local_storage.dart';
import 'package:base_2d3d_kit/core/theme/app_theme.dart';
import 'package:base_2d3d_kit/firebase_options.dart';
import 'package:base_2d3d_kit/services/push_notificaiton_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.init();
  final container = ProviderContainer();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await PushNotificationService.initialize(container);

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: EasyLocalization(
        supportedLocales: [Locale('en'), Locale('my')],
        path: 'assets/translations',
        fallbackLocale: Locale('en'),
        child: const ProviderScope(child: MyApp()),
      ),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      debugShowCheckedModeBanner: false,
      title: 'Base 2D3D Kit',
      theme: AppTheme.getLightTheme(context.locale),
      routerConfig: router,
    );
  }
}
