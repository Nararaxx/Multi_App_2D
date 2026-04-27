import 'package:billion_mobile/core/storage/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class IntroCheckScreen extends StatefulWidget {
  const IntroCheckScreen({super.key});

  @override
  State<IntroCheckScreen> createState() => _IntroCheckScreenState();
}

class _IntroCheckScreenState extends State<IntroCheckScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final isFirstRun = LocalStorage.isFirstRun();
      if (isFirstRun) {
        context.go('/onboarding');
      } else {
        context.go('/home');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
