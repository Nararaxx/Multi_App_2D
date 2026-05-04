import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(
        title: "ထိုးမှတ်တမ်း",
      ),
      body: Text("history screen")
    );
  }
}
