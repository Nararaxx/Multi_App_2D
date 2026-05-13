import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/confirm_dialog.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/threed_bet_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ThreedBetUpdate extends ConsumerWidget {
  const ThreedBetUpdate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final betList = ref.watch(threedBetProvider);
    final notifier = ref.read(threedBetProvider.notifier);

    void handleDelete() {
      showDialog(
        context: context,
        builder: (context) => ConfirmDialog(
          title: "delete_all_bet_title".tr(),
          message: "delete_all_bet_des".tr(),
          confirmText: "con_btn".tr(),
          cancelText: "can_btn".tr(),
          confirmColor: AppColors.error,
          onConfirm: () {
            notifier.clearAll();
            context.pop();
            context.pop();
          },
        ),
      );
    }

    return Scaffold(
      appBar: MyAppbar(
        title: "edit".tr(),
        actions: [
          SizedBox(
            height: 32,
            child: AppButton(
              text: "delete".tr(),
              variant: AppButtonVariant.outlined,
              foregroundColor: betList.isNotEmpty
                  ? AppColors.error
                  : Colors.black.withValues(alpha: .5),
              onPressed: betList.isNotEmpty ? handleDelete : null,
            ),
          ),
          SizedBox(width: 16),
        ],
      ),
    );
  }
}
