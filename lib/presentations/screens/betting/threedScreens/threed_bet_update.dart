import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/core/utils/get_multiplier.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/widgets/bet_amount_player.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_table.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/confirm_dialog.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/active_session_provider.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:base_2d3d_kit/providers/threed/threed_bet_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ThreedBetUpdate extends ConsumerWidget {
  const ThreedBetUpdate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value?.user;
    final activeSession = ref.watch(activeSessionProvider);
    final betList = ref.watch(threedBetProvider);
    final notifier = ref.read(threedBetProvider.notifier);
     final displayMultiplier = BetMultiplierUtils.getBetMultiplier(
      activeSession: activeSession,
      accountType: user?.userAccountType,
    );

    final rows = betList.map((item) {
      final controller = TextEditingController(text: item.betAmount.toString());

      return [
        item.betNumber,
        displayMultiplier,
        Center(
          child: InkWell(
            onTap: () => notifier.removeBet(item.betNumber),
            child: Icon(
              PhosphorIcons.trash(),
              size: 20,
              color: AppColors.error,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: BetAmountPlayer(
            controller: controller,
            onChanged: () {
              final newAmount = int.tryParse(controller.text) ?? 0;
              notifier.updateBetAmount(item.betNumber, newAmount);
            },
          ),
        ),
      ];
    }).toList();

    void handleDeleteAll() {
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
              onPressed: betList.isNotEmpty ? handleDeleteAll : null,
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: betList.isNotEmpty
                ? SingleChildScrollView(
                    padding: const EdgeInsets.all(12),
                    child: AppTable(
                      // Table headers
                      headers: ["number", "multiplier", "", "bet_amount"],
                      rows: rows,
                      columnFlex: [2, 2, 1, 4],
                    ),
                  )
                : const Center(child: Text("No Data")),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: AppButton(
              text: "con_btn".tr(),
              onPressed: () => context.pop(),
            ),
          ),
        ],
      ),
    );
  }
}
