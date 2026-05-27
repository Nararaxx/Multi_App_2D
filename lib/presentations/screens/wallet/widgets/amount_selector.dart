import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_text_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AmountSelector extends StatelessWidget {
  final int? selectedAmount;
  final TextEditingController amountController;
  final ValueChanged<int?> onAmountSelected;
  final List<int> chipAmounts = const [
    1000,
    5000,
    10000,
    50000,
    100000,
    200000,
    400000,
    500000,
  ];

  const AmountSelector({
    super.key,
    required this.selectedAmount,
    required this.amountController,
    required this.onAmountSelected,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text("choose_amount".tr(), style: textTheme.bodyMedium),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: chipAmounts.map((amt) {
            return AppButton(
              text: "$amt",
              variant: selectedAmount == amt
                  ? AppButtonVariant.filled
                  : AppButtonVariant.outlined,
              onPressed: () {
                amountController.clear();
                onAmountSelected(amt);
                amountController.text = amt.toString();
              },
              width: 95,
              borderRadius: 8,
            );
          }).toList(),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 24.0),
              child: Text("or".tr(), style: textTheme.headlineSmall),
            ),
          ],
        ),
        AppTextField(
          label: "",
          hint: "10000",
          controller: amountController,
          keyboardType: TextInputType.number,
          validator: (val) {
            if (selectedAmount == null && (val == null || val.isEmpty)) {
              return "enter_amount".tr();
            }
            return null;
          },
        ),
      ],
    );
  }
}
