import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/core/utils/twod_quick_data_helper.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/widgets/twod_quick_section_card.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_text_field.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/twod/twod_bet_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TwodQuickSelectScreen extends ConsumerStatefulWidget {
  const TwodQuickSelectScreen({super.key});

  @override
  ConsumerState<TwodQuickSelectScreen> createState() =>
      _TwodQuickSelectScreenState();
}

class _TwodQuickSelectScreenState extends ConsumerState<TwodQuickSelectScreen> {
  List<String> selectedBrakes = [];
  List<String> selectedSpecials = [];
  List<String> selectedPatThees = [];
  List<String> selectedHteiks = [];
  List<String> selectedNauts = [];

  final TextEditingController _amountController = TextEditingController();

  final List<String> brakes = TwodQuickDataHelper.brakes;
  final List<String> specials = TwodQuickDataHelper.specials;
  final List<String> patThees = TwodQuickDataHelper.patThees;
  final List<String> hteiks = TwodQuickDataHelper.hteiks;
  final List<String> nauts = TwodQuickDataHelper.nauts;

  List<String> selectedNumbers = [];

  void _updateSelectedNumbers() {
    setState(() {
      selectedNumbers = TwodQuickDataHelper.generateNumbers(
        selectedBrakes: selectedBrakes,
        selectedSpecials: selectedSpecials,
        selectedPatThees: selectedPatThees,
        selectedHteiks: selectedHteiks,
        selectedNauts: selectedNauts,
      );
    });
  }

  void _toggleSelection(List<String> list, String value) {
    setState(() {
      if (list.contains(value)) {
        list.remove(value);
      } else {
        list.add(value);
      }
    });
    _updateSelectedNumbers();
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    void submitBets() {
      final amountText = _amountController.text.trim();

      // ၁။ ဂဏန်း ရွေးထားခြင်း ရှိမရှိ စစ်ဆေးခြင်း
      if (selectedNumbers.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: AppColors.error,
            content: Text(
              'please_select_numbers_first'.tr(),
              style: textTheme.bodySmall?.copyWith(color: Colors.white),
            ),
          ),
        );
        return;
      }

      // ၂။ Bet Amount ထည့်ထားခြင်း ရှိမရှိ စစ်ဆေးခြင်း
      if (amountText.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: AppColors.error,
            content: Text(
              'enter_bet_amount'.tr(),
              style: textTheme.bodySmall?.copyWith(color: Colors.white),
            ),
          ),
        );
        return;
      }

      final amount = int.tryParse(amountText);
      if (amount == null || amount <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: AppColors.error,
            content: Text(
              'invalid_bet_amount'.tr(),
              style: textTheme.bodySmall?.copyWith(color: Colors.white),
            ),
          ),
        );
        return;
      }

      ref
          .read(twodBetProvider.notifier)
          .addMultipleBets(
            numbers: selectedNumbers,
            amount: amount,
            isR: false,
          );

      context.pop();
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: MyAppbar(
        title: "2D ${"quick_select".tr()}",
        onBackPress: () => context.pop(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ၁။ ဘရိတ် Section
              TwodQuickSectionCard(
                title: "ဘရိတ်",
                items: brakes,
                selectedItems: selectedBrakes,
                onSelected: (val) => _toggleSelection(selectedBrakes, val),
              ),
              const SizedBox(height: 12),

              // ၂။ အထူး Section
              TwodQuickSectionCard(
                title: "အထူး",
                items: specials,
                selectedItems: selectedSpecials,
                onSelected: (val) => _toggleSelection(selectedSpecials, val),
              ),
              const SizedBox(height: 12),

              // ၃။ ပတ်သီး Section
              TwodQuickSectionCard(
                title: "ပတ်သီး",
                items: patThees,
                selectedItems: selectedPatThees,
                onSelected: (val) => _toggleSelection(selectedPatThees, val),
              ),
              const SizedBox(height: 12),

              // ၄။ ထိပ် Section
              TwodQuickSectionCard(
                title: "ထိပ်",
                items: hteiks,
                selectedItems: selectedHteiks,
                onSelected: (val) => _toggleSelection(selectedHteiks, val),
              ),
              const SizedBox(height: 12),

              // ၅။ နောက် Section
              TwodQuickSectionCard(
                title: "နောက်",
                items: nauts,
                selectedItems: selectedNauts,
                onSelected: (val) => _toggleSelection(selectedNauts, val),
              ),
              const SizedBox(height: 12),

              // ၆။ ရွေးချယ်ထားသော ဂဏန်းများ ပြသရန်နေရာ
              if (selectedNumbers.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.cardBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppButton(
                        text:
                            "ရွေးချယ်ထားသော ဂဏန်းများ (${selectedNumbers.length})",
                        borderRadius: 8,
                        backgroundColor: AppColors.hightlight,
                        onPressed: () {},
                      ),
                      const SizedBox(height: 8),

                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 6,
                              crossAxisSpacing: 6,
                              mainAxisSpacing: 6,
                              childAspectRatio: 45 / 25,
                            ),
                        itemCount: selectedNumbers.length,
                        itemBuilder: (context, index) {
                          final number = selectedNumbers[index];
                          return Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.primary.withValues(alpha: .2),
                              ),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(number, style: textTheme.bodySmall),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.cardBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  children: [
                    AppTextField(
                      label: "bet_amount".tr(),
                      hint: "1000",
                      controller: _amountController,
                    ),
                    const SizedBox(height: 12),
                    AppButton(
                      text: "fill_slots".tr(),
                      onPressed: selectedNumbers.isEmpty ? null : submitBets,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}