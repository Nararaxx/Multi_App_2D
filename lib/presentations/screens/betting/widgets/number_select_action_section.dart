import 'package:base_2d3d_kit/core/utils/get_multiplier.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/widgets/bet_amount_player.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/providers/active_session_provider.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BettingActionSection extends ConsumerWidget {
  final String balance;
  final TextEditingController betAmountController;
  final int step;
  final String totalCount;
  final String totalAmount;
  final VoidCallback onBetPressed;
  final VoidCallback onBetAmountChanged;
  final bool isRSelected;
  final VoidCallback onRToggled;

  const BettingActionSection({
    super.key,
    required this.balance,
    required this.betAmountController,
    this.step = 100,
    required this.totalCount,
    required this.totalAmount,
    required this.onBetPressed,
    required this.onBetAmountChanged,
    required this.isRSelected,
    required this.onRToggled,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final user = ref.watch(authProvider).value?.user;
    final activeSession = ref.watch(activeSessionProvider);
    final displayMultiplier = BetMultiplierUtils.getBetMultiplier(
      activeSession: activeSession,
      accountType: user?.userAccountType,
    );
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Icon(
                      Icons.add_circle,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "${"balance".tr()} : $balance ${"kyat".tr()}",
                        style: textTheme.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onRToggled,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: isRSelected
                            ? AppColors.primary
                            : Colors.transparent,
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.2),
                        ),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(4),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "R",
                          style: textTheme.labelSmall?.copyWith(
                            color: isRSelected
                                ? Colors.white
                                : AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    Text(
                      "${"multiplier".tr()} * $displayMultiplier",
                      style: textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text("${"bet_amount".tr()} : ", style: textTheme.bodySmall),
              const SizedBox(width: 8),
              Expanded(
                child: BetAmountPlayer(
                  controller: betAmountController,
                  step: step,
                  onChanged: onBetAmountChanged,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          Row(
            children: [
              Text("${"number".tr()} : ", style: textTheme.labelSmall),
              Expanded(child: _buildValueBox(totalCount, textTheme)),
              const SizedBox(width: 12),
              Text(
                "${"total_amount".tr()} : ",
                style: textTheme.labelSmall,
              ),
              Expanded(child: _buildValueBox(totalAmount, textTheme)),
            ],
          ),
          const SizedBox(height: 12),

          AppButton(text: "con_btn".tr(), onPressed: onBetPressed),
        ],
      ),
    );
  }

  Widget _buildValueBox(String value, TextTheme textTheme) {
    return Container(
      height: 32,
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        border: Border.all(color: AppColors.primary.withValues(alpha: .2)),
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: textTheme.labelSmall,),
    );
  }
}
