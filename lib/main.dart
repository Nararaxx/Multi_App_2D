import 'package:base_2d3d_kit/core/router/app_router.dart';
import 'package:base_2d3d_kit/core/storage/local_storage.dart';
import 'package:base_2d3d_kit/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.init();

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Course App',
      theme: AppTheme.lightTheme,
      routerConfig: router,
    );
  }
}
