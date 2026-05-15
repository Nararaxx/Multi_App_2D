import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/core/utils/bettting_logic.dart';
import 'package:base_2d3d_kit/data/local/tables/threed_number.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/widgets/number_item.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/widgets/number_select_action_section.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:base_2d3d_kit/providers/threed/threed_bet_provider.dart';
import 'package:base_2d3d_kit/providers/threed/threed_number_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ThreedSelectScreen extends ConsumerStatefulWidget {
  const ThreedSelectScreen({super.key});

  @override
  ConsumerState<ThreedSelectScreen> createState() => _ThreedSelectScreenState();
}

class _ThreedSelectScreenState extends ConsumerState<ThreedSelectScreen> {
  late TextEditingController _betAmountController;

  @override
  void initState() {
    super.initState();
    _betAmountController = TextEditingController(text: "100");
  }

  // R Selected ဖြစ်နေရင် ပတ်ဂဏန်းတွေပါ တွက်ချက်ပြီး အရေအတွက်စုစုပေါင်း ရှာပေးရန်
  int _getTotalBetCount(Set<String> selectedNumbers, bool isRSelected) {
    if (!isRSelected) return selectedNumbers.length;

    Set<String> allPermutedNumbers = {};
    for (var num in selectedNumbers) {
      allPermutedNumbers.addAll(BetttingLogic.generatePermutations(num));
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
    final threedState = ref.watch(threedNumberProvider);
    final notifier = ref.read(threedNumberProvider.notifier);
    final user = ref.watch(authProvider).value?.user;
    final isRSelected = threedState.value?.isRSelected ?? false;
    final selectedNumbers = threedState.value?.selectedNumbers ?? <String>{};
    final totalCount = _getTotalBetCount(selectedNumbers, isRSelected);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: MyAppbar(title: "play_3d".tr(), onBackPress: () => context.pop()),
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
              // Header Info
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _infoText("date".tr(), " : 1 May 2026", textTheme),
                  _infoText("close_time".tr(), " : 2:30 PM", textTheme),
                ],
              ),
              const SizedBox(height: 16),

              // Range Selection Tab (Fixed Height/Layout)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.1),
                  ),
                ),
                child: Table(
                  children: List.generate(3, (rowIndex) {
                    return TableRow(
                      children: List.generate(4, (colIndex) {
                        final index = (rowIndex * 4) + colIndex;
                        if (index >= 10) return const SizedBox.shrink();

                        final start = index * 100;
                        final end = start + 99;
                        final rangeText =
                            "${start.toString().padLeft(3, '0')}-${end.toString().padLeft(3, '0')}";
                        final isSelected =
                            (threedState.value?.currentPage ?? 0) == index;

                        return InkWell(
                          onTap: () => notifier.changePage(index),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Center(
                              child: Text(
                                rangeText,
                                style: textTheme.labelSmall?.copyWith(
                                  fontSize: 11,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: isSelected
                                      ? AppColors.primary
                                      : Colors.grey.shade600,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 20),

              // Numbers Grid with Skeletonizer
              Skeletonizer(
                enabled: threedState.isLoading,
                child: threedState.when(
                  data: (state) => GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 5,
                          crossAxisSpacing: 5,
                          childAspectRatio: 1,
                        ),
                    itemCount: state.numbers.length,
                    itemBuilder: (context, index) {
                      final item = state.numbers[index];
                      final isSelected = state.selectedNumbers.contains(
                        item.number,
                      );
                      return NumberItem(
                        number: item.number,
                        status: item.status,
                        isSelected: isSelected,
                        onTap: () {
                          if (item.status == BetNumberStatus.activated) {
                            notifier.toggleSelection(item.number);
                          }
                        },
                      );
                    },
                  ),
                  // Loading state is now handled by Skeletonizer using a mock grid
                  loading: () => GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 5,
                          crossAxisSpacing: 5,
                          childAspectRatio: 1,
                        ),
                    itemCount: 70,
                    itemBuilder: (context, index) => NumberItem(
                      number: "000",
                      status: BetNumberStatus.activated,
                      onTap: () {},
                      isSelected: false,
                    ),
                  ),
                  error: (err, _) => Center(child: Text('Error: $err')),
                ),
              ),

              const SizedBox(height: 24),

              // Bottom Action Section
              BettingActionSection(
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
                      .read(threedBetProvider.notifier)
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
                  context.push("/3d-bet-list");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoText(String label, String value, TextTheme textTheme) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(color: AppColors.primary, fontSize: 14),
        children: [
          TextSpan(text: label, style: textTheme.bodySmall),
          TextSpan(text: value, style: textTheme.bodySmall),
        ],
      ),
    );
  }
}
