import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/render_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PaymentMethodSelector extends StatelessWidget {
  final List<dynamic> methods;
  final String? selectedMethodId;
  final Function(String id) onSelect;
  final bool? showLabel;

  const PaymentMethodSelector({
    super.key,
    required this.methods,
    this.selectedMethodId,
    required this.onSelect,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final currentSelectedId =
        selectedMethodId ??
        (methods.isNotEmpty ? methods.first['id'].toString() : null);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showLabel == true) ...[
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              "choose_payment_method".tr(),
              style: textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: 8),
        ],
        Wrap(
          spacing: 8,
          runSpacing: 12,
          children: methods.map((bank) {
            final String id = bank['id'].toString();
            final bool isSelected = currentSelectedId == id;

            return GestureDetector(
              onTap: () => onSelect(id),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    width: 2.5,
                  ),
                ),
                child: RenderImage(
                  height: 70,
                  width: 70,
                  imageUrl: bank['image'],
                  borderRadius: 10,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
