import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/confirm_dialog.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TwodBettingScreen extends StatelessWidget {
  const TwodBettingScreen({super.key});

  void _showExitConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => ConfirmDialog(
        title: "confirm_exit_title".tr(),
        message: "confirm_exit_msg".tr(),
        confirmText: "con_btn".tr(),
        cancelText: "can_btn".tr(),
        confirmColor: AppColors.primary,
        onConfirm: () {
          context.pop();
          context.pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(
        title: "play_2d".tr(),
        onBackPress: () => _showExitConfirmation(context),
      ),
      body: const Center(child: Text("2D Betting Content Here")),
    );
  }
}
