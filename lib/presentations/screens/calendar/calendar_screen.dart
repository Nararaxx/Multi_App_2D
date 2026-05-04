import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:flutter/material.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(
        title: "ပြက္ခဒိန်",
      ),
      body: Text("calendar screen")
    );
  }
}
