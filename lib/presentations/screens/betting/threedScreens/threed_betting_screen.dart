import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/core/utils/datetime_utils.dart';
import 'package:base_2d3d_kit/models/session_model.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/widgets/bet_amount_player.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/announcement_bar.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_checkbox.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_text_field.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/confirm_dialog.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/active_session_provider.dart';
import 'package:base_2d3d_kit/providers/threed/threed_bet_provider.dart';
import 'package:base_2d3d_kit/providers/threed/threed_place_bet_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ThreedBettingScreen extends ConsumerStatefulWidget {
  const ThreedBettingScreen({super.key});

  @override
  ConsumerState<ThreedBettingScreen> createState() =>
      _ThreedBettingScreenState();
}

class _ThreedBettingScreenState extends ConsumerState<ThreedBettingScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _amountController = TextEditingController(
    text: "100",
  );
  bool _isRChecked = false;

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
          ref.read(threedBetProvider.notifier).clearAll();
          ref.read(placeBetProvider.notifier).resetState();
          context.pop();
          context.pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeSession = ref.watch(activeSessionProvider);
    final status = activeSession.status;
    final textTheme = Theme.of(context).textTheme;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        _showExitConfirmation(context);
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: MyAppbar(
          title: "play_3d".tr(),
          onBackPress: () => _showExitConfirmation(context),
          actions: [
            SizedBox(
              height: 32,
              child: AppButton(
                text: "selected_numbers".tr(),
                onPressed: () => context.push("/3d-bet-list"),
                width: 150,
              ),
            ),
            SizedBox(width: 16),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 14.0, right: 14, bottom: 14),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.2),
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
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
                  const SizedBox(height: 16),

                  // Total Amount Display
                  AnnouncementBar(
                    message: "total_amount".tr(),
                    trailingText: "${_amountController.text} ${"kyat".tr()}",
                  ),
                  const SizedBox(height: 24),

                  // Input Row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextField(
                          label: "bet_number".tr(),
                          hint: "123",
                          controller: _numberController,
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "input_number".tr();
                            }
                            if (value.length != 3) {
                              return "three_digits_required".tr();
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 4,
                                bottom: 8,
                              ),
                              child: Text(
                                "bet_amt".tr(),
                                style: textTheme.labelSmall?.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                            BetAmountPlayer(
                              controller: _amountController,
                              onChanged: () => setState(() {}),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // R Checkbox
                  AppCheckbox(
                    label: "tap_to_rumble".tr(),
                    value: _isRChecked,
                    onChanged: (val) =>
                        setState(() => _isRChecked = val ?? false),
                    textStyle: textTheme.bodySmall?.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  const Spacer(),

                  AppButton(
                    text: "fill_slots".tr(),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final number = _numberController.text;
                        final amount =
                            int.tryParse(_amountController.text) ?? 0;

                        ref
                            .read(threedBetProvider.notifier)
                            .addBet(
                              number: number,
                              amount: amount,
                              isR: _isRChecked,
                            );

                        _numberController.clear();
                        setState(() => _isRChecked = false);
                        context.push("/3d-bet-list");
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  AppButton(
                    width: double.infinity,
                    text: "select_from_list".tr(),
                    variant: AppButtonVariant.outlined,
                    onPressed: () => context.push("/3d-bet-select-list"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
