import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final router = GoRouter.of(context);

        if (router.canPop()) {
          router.pop();
        } else {
          if (context.mounted) {
            context.go("/home");
          }
        }
      },
      child: Scaffold(
        appBar: MyAppbar(
          title: "ထိုးမှတ်တမ်း",
        ),
        body: Text("history screen")
      ),
    );
  }
}
