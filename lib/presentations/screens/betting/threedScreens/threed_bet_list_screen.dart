import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/announcement_bar.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_table.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/confirm_dialog.dart';
import 'package:base_2d3d_kit/presentations/widgets/empty_state_widget.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/threed_bet_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ThreedBetListScreen extends ConsumerWidget {
  const ThreedBetListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final betList = ref.watch(threedBetProvider);
    final notifier = ref.read(threedBetProvider.notifier);

    final rows = betList.map((item) {
      return [
        item.betNumber,
        "600",
        item.betAmount.toString(),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {},
              child: Icon(
                PhosphorIcons.pen(),
                size: 18,
                color: Colors.black.withValues(alpha: .5),
              ),
            ),
            const SizedBox(width: 8),
            InkWell(
              onTap: () => notifier.removeBet(item.betNumber),
              child: Icon(
                PhosphorIcons.trash(),
                size: 18,
                color: AppColors.error,
              ),
            ),
          ],
        ),
      ];
    }).toList();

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
      backgroundColor: AppColors.background,
      appBar: MyAppbar(
        title: "play_3d".tr(),
        onBackPress: () => context.pop(),
        actions: [
          SizedBox(
            height: 32,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppButton(
                  text: "edit".tr(),
                  width: 80,
                  onPressed: betList.isNotEmpty ? () => context.push("/3d-bet-list-edit") : null,
                ),
                SizedBox(width: 8),
                AppButton(
                  text: "delete".tr(),
                  variant: AppButtonVariant.outlined,
                  foregroundColor: betList.isNotEmpty
                      ? AppColors.error
                      : Colors.black.withValues(alpha: .5),
                  onPressed: betList.isNotEmpty ? handleDelete : null,
                ),
                SizedBox(width: 16),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            AnnouncementBar(
              message: "total_amount".tr(),
              trailingText: "${notifier.totalAmount} ${"kyat".tr()}",
            ),
            const SizedBox(height: 16),

            Expanded(
              child: rows.isNotEmpty
                  ? SingleChildScrollView(
                      child: AppTable(
                        headers: ["number", "multiplier", "bet_amount", ""],
                        rows: rows,
                      ),
                    )
                  : EmptyStateWidget(
                      icon: PhosphorIcons.warning(),
                      title: "no_bet_number_title".tr(),
                      description: "no_bet_number_des".tr(),
                    ),
            ),

            const SizedBox(height: 16),
            AppButton(text: "place_bet".tr(), onPressed: () {}),
            const SizedBox(height: 12),
            AppButton(
              text: "add_more_entries".tr(),
              width: double.infinity,
              variant: AppButtonVariant.outlined,
              onPressed: () => context.pop(),
            ),
            SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
