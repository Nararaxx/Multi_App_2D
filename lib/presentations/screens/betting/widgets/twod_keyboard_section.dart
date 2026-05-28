import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/session_model.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/providers/active_session_provider.dart';
import 'package:base_2d3d_kit/providers/twod/twod_bet_provider.dart';
import 'package:base_2d3d_kit/providers/twod/twod_place_bet_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:base_2d3d_kit/core/utils/bettting_logic.dart';

class TwodKeyboardSection extends ConsumerStatefulWidget {
  const TwodKeyboardSection({super.key});

  @override
  ConsumerState<TwodKeyboardSection> createState() =>
      _TwodKeyboardSectionState();
}

class _TwodKeyboardSectionState extends ConsumerState<TwodKeyboardSection> {
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  bool _isKeyboardVisible = true;
  final FocusNode _numberFocus = FocusNode();
  final FocusNode _amountFocus = FocusNode();
  FocusNode? _currentFocus;

  @override
  void initState() {
    super.initState();
    _currentFocus = _numberFocus;
    _numberFocus.addListener(() {
      if (_numberFocus.hasFocus) setState(() => _currentFocus = _numberFocus);
    });
    _amountFocus.addListener(() {
      if (_amountFocus.hasFocus) setState(() => _currentFocus = _amountFocus);
    });
  }

  @override
  void dispose() {
    _numberController.dispose();
    _amountController.dispose();
    _numberFocus.dispose();
    _amountFocus.dispose();
    super.dispose();
  }

  bool _hasAnySpecialSymbol(String text) {
    return text.contains('/') || text.contains('*') || text.contains('R');
  }

  void _onKeyTap(String value) {
    if (_currentFocus == null) return;
    final controller = _currentFocus == _numberFocus
        ? _numberController
        : _amountController;

    final currentText = controller.text;

    if (_currentFocus == _amountFocus) {
      if (value == "R" || value == "/" || value == "//" || value == "*") return;
      setState(() {
        controller.text = currentText + value;
      });
      return;
    }

    if (value == "R" || value == "*" || value == "/" || value == "//") {
      if (currentText.isEmpty) return;
      if (_hasAnySpecialSymbol(currentText)) return;

      if (value == "R") {
        // R logic က ဂဏန်း ၂လုံးပါမှ အလုပ်လုပ်ရမယ်
        if (currentText.length == 2) {
          setState(() {
            controller.text = currentText + value;
          });
        }
      } else if (value == "*") {
        // ထိပ်/ပါ က ဂဏန်း ၁ လုံးပဲ လက်ခံမယ်
        if (currentText.length == 1) {
          setState(() {
            controller.text = currentText + value;
          });
        }
      } else {
        // အခွေ သို့မဟုတ် ခွေ/ပူး က ဂဏန်းအများကြီး လက်ခံနိုင်တယ်
        setState(() {
          controller.text = currentText + value;
        });
      }
    } else {
      if (currentText.contains('R') || currentText.contains('*')) return;
      if (currentText.contains('/')) return;

      setState(() {
        controller.text = currentText + value;
      });
    }
  }

  void _onBackspace() {
    if (_currentFocus == null) return;
    final controller = _currentFocus == _numberFocus
        ? _numberController
        : _amountController;
    if (controller.text.isNotEmpty) {
      setState(() {
        if (controller.text.endsWith('//')) {
          controller.text = controller.text.substring(
            0,
            controller.text.length - 2,
          );
        } else {
          controller.text = controller.text.substring(
            0,
            controller.text.length - 1,
          );
        }
      });
    }
  }

  void _onEnterPressed() {
    final numberText = _numberController.text.trim();
    final amountText = _amountController.text.trim();

    if (numberText.isEmpty || amountText.isEmpty) return;

    final int? amount = int.tryParse(amountText);
    if (amount == null || amount <= 0) return;

    final notifier = ref.read(twodBetProvider.notifier);

    if (numberText.endsWith('//')) {
      final rawNumbers = numberText.substring(0, numberText.length - 2);
      final generated = BetttingLogic.generateKhwayNumbers(rawNumbers);
      notifier.addMultipleBets(numbers: generated, amount: amount, isR: false);
    } else if (numberText.endsWith('/')) {
      final rawNumbers = numberText.substring(0, numberText.length - 1);
      final generated = BetttingLogic.generateKhwayNumbersWithoutPairs(
        rawNumbers,
      );
      notifier.addMultipleBets(numbers: generated, amount: amount, isR: false);
    } else if (numberText.endsWith('*')) {
      final rawNumbers = numberText.substring(0, numberText.length - 1);
      final generated = BetttingLogic.generateHteikNumbers(rawNumbers);
      notifier.addMultipleBets(numbers: generated, amount: amount, isR: false);
    } else if (numberText.endsWith('R')) {
      final rawNumbers = numberText.substring(0, numberText.length - 1);
      final generated = BetttingLogic.generate2DPermutations(rawNumbers);
      notifier.addMultipleBets(numbers: generated, amount: amount, isR: true);
    } else {
      if (numberText.length != 2) return;
      notifier.addBet(number: numberText, amount: amount, isR: false);
    }

    setState(() {
      _numberController.clear();
      _amountController.clear();
      _currentFocus = _numberFocus;
      _numberFocus.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final activeSession = ref.watch(activeSessionProvider);
    final placeBetState = ref.watch(twodPlaceBetProvider);
    final betList = ref.watch(twodBetProvider);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: EdgeInsetsDirectional.only(top: 12),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_isKeyboardVisible) ...[
            Row(
              children: [
                Expanded(
                  child: _buildCustomTextField(
                    textTheme: textTheme,
                    label: "bet_number".tr(),
                    hint: "12",
                    controller: _numberController,
                    focusNode: _numberFocus,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildCustomTextField(
                    textTheme: textTheme,
                    label: "bet_amt".tr(),
                    hint: "1000",
                    controller: _amountController,
                    focusNode: _amountFocus,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            SizedBox(
              height: 35,
              child: Row(
                children: [
                  Expanded(
                    child: AppButton(
                      text: "ခွေ/ပူး",
                      borderRadius: 6,
                      onPressed: () => _onKeyTap("//"),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: AppButton(
                      text: "select_list".tr(),
                      borderRadius: 6,
                      onPressed: () => context.push("/2d-bet-select-list"),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            SizedBox(
              height: 35,
              child: Row(
                children: [
                  Expanded(
                    flex: 11,
                    child: AppButton(
                      text: "အမြန်",
                      borderRadius: 6,
                      onPressed: () => context.push("/2d-quick-select"),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    flex: 14,
                    child: AppButton(
                      text: "ထိပ်/ပါ",
                      borderRadius: 6,
                      onPressed: () => _onKeyTap("*"),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    flex: 8,
                    child: AppButton(
                      text: "R",
                      borderRadius: 6,
                      onPressed: () => _onKeyTap("R"),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    flex: 8,
                    child: AppButton(
                      text: "X",
                      variant: AppButtonVariant.outlined,
                      borderRadius: 6,
                      foregroundColor: AppColors.error,
                      borderColor: AppColors.error,
                      onPressed: _onBackspace,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      _buildKeyboardRow(["1", "2", "3"]),
                      const SizedBox(height: 6),
                      _buildKeyboardRow(["4", "5", "6"]),
                      const SizedBox(height: 6),
                      _buildKeyboardRow(["7", "8", "9"]),
                      const SizedBox(height: 6),
                      _buildKeyboardRow(["0", "00", "000"]),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      AppButton(
                        text: "အခွေ",
                        borderRadius: 6,
                        backgroundColor: const Color(0xff23E8F7),
                        onPressed: () => _onKeyTap("/"),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        height: 132,
                        child: AppButton(
                          text: "Enter",
                          borderRadius: 6,
                          backgroundColor: const Color(0xff6DD8F5),
                          onPressed: _onEnterPressed,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],

          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: "place_bet".tr(),
                  isLoading: placeBetState.isLoading,
                  borderRadius: 30,
                  onPressed: (placeBetState.isLoading || betList.isEmpty)
                      ? null
                      : () {
                          ref
                              .read(twodPlaceBetProvider.notifier)
                              .executePlaceBet(
                                betDate:
                                    (activeSession.status == SessionStatus.open
                                        ? activeSession.betDate
                                        : activeSession.nextSessionDate) ??
                                    "",
                                betTime: activeSession.betTime ?? "",
                                numberRequests: betList,
                              );
                        },
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: () {
                  setState(() {
                    _isKeyboardVisible = !_isKeyboardVisible;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _isKeyboardVisible
                        ? PhosphorIcons.caretDown()
                        : PhosphorIcons.keyboard(),
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomTextField({
    required TextTheme textTheme,
    required String label,
    required String hint,
    required TextEditingController controller,
    required FocusNode focusNode,
  }) {
    final isFocused = _currentFocus == focusNode;
    return GestureDetector(
      onTap: () {
        focusNode.requestFocus();
        setState(() => _currentFocus = focusNode);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(color: AppColors.primary),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isFocused ? Colors.blue : Colors.grey[300]!,
                width: isFocused ? 2 : 1,
              ),
            ),
            child: Text(
              controller.text.isEmpty ? hint : controller.text,
              style: textTheme.labelSmall?.copyWith(
                color: controller.text.isNotEmpty
                    ? Colors.black
                    : Colors.black.withValues(alpha: .2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeyboardRow(List<String> keys) {
    return Row(
      children: keys.asMap().entries.map((entry) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: entry.key == keys.length - 1 ? 0 : 4,
            ),
            child: AppButton(
              text: entry.value,
              variant: AppButtonVariant.outlined,
              borderRadius: 6,
              backgroundColor: AppColors.cardBg,
              borderColor: AppColors.primary.withValues(alpha: .2),
              foregroundColor: Colors.black,
              onPressed: () => _onKeyTap(entry.value),
            ),
          ),
        );
      }).toList(),
    );
  }
}
