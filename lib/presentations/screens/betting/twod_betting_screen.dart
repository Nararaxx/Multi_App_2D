import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TwodBettingScreen extends StatelessWidget {
  const TwodBettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(title: "play_2d".tr(), onBackPress: ()=> context.pop(),),
    );
  }
}