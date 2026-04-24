import 'package:billion_mobile/core/storage/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class IntroCheckScreen extends StatelessWidget {
  const IntroCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: LocalStorage.isFirstRun(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Data ရပြီဆိုရင် လမ်းကြောင်းခွဲမယ်
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (snapshot.data == true) {
            context.go('/onboarding');
          } else {
            context.go('/home');
          }
        });

        return const Scaffold(body: SizedBox.shrink());
      },
    );
  }
}
