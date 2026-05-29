import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/core/utils/datetime_utils.dart';
import 'package:base_2d3d_kit/core/utils/get_multiplier.dart';
import 'package:base_2d3d_kit/models/session_model.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/widgets/twod_keyboard_section.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/announcement_bar.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_table.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/confirm_dialog.dart';
import 'package:base_2d3d_kit/presentations/widgets/empty_state_widget.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/active_session_provider.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:base_2d3d_kit/providers/twod/twod_place_bet_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:base_2d3d_kit/providers/twod/twod_bet_provider.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class TwodBettingScreen extends ConsumerStatefulWidget {
  const TwodBettingScreen({super.key});

  @override
  ConsumerState<TwodBettingScreen> createState() => _TwodBettingScreenState();
}

class _TwodBettingScreenState extends ConsumerState<TwodBettingScreen> {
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
          ref.read(twodBetProvider.notifier).clearAll();
          ref.read(twodPlaceBetProvider.notifier).resetState();
          context.pop();
          context.pop();
        },
      ),
    );
  }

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
          ref.read(twodBetProvider.notifier).clearAll();
          context.pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).value?.user;
    final activeSession = ref.watch(activeSessionProvider);
    final status = activeSession.status;
    final textTheme = Theme.of(context).textTheme;
    final betList = ref.watch(twodBetProvider);
    final totalAmount = ref.watch(twodBetProvider.notifier).totalAmount;

    final displayMultiplier = BetMultiplierUtils.getBetMultiplier(
      activeSession: activeSession,
      accountType: user?.userAccountType,
    );

    ref.listen<AsyncValue<TwodPlaceBetState>>(twodPlaceBetProvider, (
      previous,
      next,
    ) {
      next.whenOrNull(
        data: (data) async {
          if (data.status == TwodPlaceBetStatus.success) {
            await ref.read(authProvider.notifier).fetchAndSetProfile();
            if (!context.mounted) return;
            context.go("/2d-success");
          }
        },
        error: (error, stackTrace) {
          String errorMessage = error.toString();
          if (errorMessage.contains('Exception:')) {
            errorMessage = errorMessage.replaceAll('Exception:', '').trim();
          }

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                errorMessage,
                style: textTheme.labelSmall?.copyWith(color: Colors.white),
              ),
              backgroundColor: AppColors.error,
            ),
          );
          ref.read(twodPlaceBetProvider.notifier).resetState();
        },
      );
    });

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        _showExitConfirmation(context);
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: MyAppbar(
          title: "play_2d".tr(),
          onBackPress: () => _showExitConfirmation(context),
          actions: [
            SizedBox(
              height: 32,
              child: Row(
                children: [
                  AppButton(
                    text: "edit".tr(),
                    width: 80,
                    onPressed: betList.isEmpty
                        ? null
                        : () => context.push("/2d-bet-list-edit"),
                  ),
                  const SizedBox(width: 8),
                  AppButton(
                    text: "delete".tr(),
                    variant: AppButtonVariant.outlined,
                    onPressed: betList.isNotEmpty ? handleDelete : null,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.2),
              ),
            ),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${"date".tr()} : ${status == SessionStatus.open ? activeSession.betDate : activeSession.nextSessionDate}",
                              style: textTheme.bodySmall,
                            ),
                            Text(
                              "${"close_time".tr()} : ${DateTimeUtils.formatTo12Hour(activeSession.closTime ?? "")}",
                              style: textTheme.bodySmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        AnnouncementBar(
                          message: "total_amount".tr(),
                          trailingText: "$totalAmount ${"kyat".tr()}",
                        ),
                        const SizedBox(height: 12),

                        betList.isEmpty
                            ? EmptyStateWidget(
                                icon: PhosphorIcons.warning(),
                                title: "no_bet_number_title".tr(),
                                description: "no_bet_number_des".tr(),
                              )
                            : AppTable(
                                headers: const [
                                  "number",
                                  "multiplier",
                                  "bet_amount",
                                  "",
                                ],
                                columnFlex: const [2, 2, 2, 2],
                                rows: betList.map((item) {
                                  return [
                                    item.betNumber,
                                    displayMultiplier,
                                    item.betAmount.toString(),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        InkWell(
                                          onTap: () =>
                                              context.push("/2d-bet-list-edit"),
                                          child: Icon(
                                            PhosphorIcons.pen(),
                                            size: 18,
                                            color: Colors.black.withValues(
                                              alpha: .5,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        InkWell(
                                          onTap: () {
                                            ref
                                                .read(twodBetProvider.notifier)
                                                .removeBet(item.betNumber);
                                          },
                                          child: Icon(
                                            PhosphorIcons.trash(),
                                            size: 18,
                                            color: AppColors.error,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ];
                                }).toList(),
                              ),
                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),

                const Divider(height: 1, color: Colors.transparent),

                const TwodKeyboardSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
