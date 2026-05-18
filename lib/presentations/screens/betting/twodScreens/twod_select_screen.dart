import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/core/utils/bettting_logic.dart';
import 'package:base_2d3d_kit/data/local/tables/threed_number.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/widgets/number_item.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/widgets/number_select_action_section.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:base_2d3d_kit/providers/twod/twod_bet_provider.dart';
import 'package:base_2d3d_kit/providers/twod/twod_number_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TwodSelectScreen extends ConsumerStatefulWidget {
  const TwodSelectScreen({super.key});

  @override
  ConsumerState<TwodSelectScreen> createState() => _TwodSelectScreenState();
}

class _TwodSelectScreenState extends ConsumerState<TwodSelectScreen> {
  late TextEditingController _betAmountController;

  @override
  void initState() {
    super.initState();
    _betAmountController = TextEditingController(text: "100");
    _betAmountController.addListener(_onAmountChanged);
  }

  @override
  void dispose() {
    _betAmountController.removeListener(_onAmountChanged);
    _betAmountController.dispose();
    super.dispose();
  }

  void _onAmountChanged() {
    if (mounted) setState(() {});
  }

  int _getTotalBetCount(Set<String> selectedNumbers, bool isRSelected) {
    if (!isRSelected) return selectedNumbers.length;

    Set<String> allPermutedNumbers = {};
    for (var num in selectedNumbers) {
      allPermutedNumbers.addAll(BetttingLogic.generate2DPermutations(num));
    }
    return allPermutedNumbers.length;
  }

  String _calculateTotal(int totalCount) {
    int betAmount = int.tryParse(_betAmountController.text) ?? 0;
    return (totalCount * betAmount).toString();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final twodState = ref.watch(twodNumberProvider);
    final notifier = ref.read(twodNumberProvider.notifier);

    final user = ref.watch(authProvider).value?.user;

    final isRSelected = twodState.isRSelected;
    final selectedNumbers = twodState.selectedNumbers;
    final totalCount = _getTotalBetCount(selectedNumbers, isRSelected);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: MyAppbar(
        title: "play_2d".tr(),
        onBackPress: () => context.pop(),
        actions: [
          SizedBox(
            height: 32,
            child: AppButton(
              text: "quick_select".tr(),
              width: 100,
              onPressed: () => context.push("/2d-quick-select"),
            ),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Skeletonizer(
                enabled: false,
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 6,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 1,
                  ),
                  itemCount: twodState.numbers.length,
                  itemBuilder: (context, index) {
                    final numberString = twodState.numbers[index];
                    final isSelected = selectedNumbers.contains(numberString);

                    return NumberItem(
                      number: numberString,
                      status: BetNumberStatus.activated,
                      isSelected: isSelected,
                      onTap: () {
                        notifier.toggleSelection(numberString);
                      },
                    );
                  },
                ),
              ),

              BettingActionSection(
                multiplier: "85",
                balance: user?.balance.toString() ?? "0",
                betAmountController: _betAmountController,
                step: 100,
                totalCount: totalCount.toString(),
                totalAmount: _calculateTotal(totalCount),
                isRSelected: isRSelected,
                onRToggled: () {
                  notifier.toggleR();
                },
                onBetAmountChanged: () {
                  setState(() {});
                },
                onBetPressed: () {
                  final selectedList = selectedNumbers.toList();
                  final amountText = _betAmountController.text;
                  final betAmount = int.tryParse(amountText) ?? 0;

                  if (selectedList.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "no_bet_number_title".tr(),
                          style: textTheme.bodySmall?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        backgroundColor: AppColors.error,
                      ),
                    );
                    return;
                  }

                  if (betAmount <= 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "enter_bet_amount".tr(),
                          style: textTheme.bodySmall?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        backgroundColor: AppColors.error,
                      ),
                    );
                    return;
                  }

                  ref
                      .read(twodBetProvider.notifier)
                      .addMultipleBets(
                        numbers: selectedList,
                        amount: betAmount,
                        isR: isRSelected,
                      );

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "numbers_added".tr(),
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      backgroundColor: Colors.green,
                      duration: const Duration(seconds: 1),
                    ),
                  );

                  notifier.clearAll();
                  context.pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
