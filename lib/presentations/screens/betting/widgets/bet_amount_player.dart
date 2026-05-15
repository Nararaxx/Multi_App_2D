import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_icon_button.dart';
import 'package:flutter/material.dart';

class BetAmountPlayer extends StatelessWidget {
  final TextEditingController controller;
  final int step;
  final VoidCallback onChanged;

  const BetAmountPlayer({
    super.key,
    required this.controller,
    this.step = 100,
    required this.onChanged,
  });

  void _updateAmount(bool isIncrement) {
    int current = int.tryParse(controller.text) ?? 0;
    if (isIncrement) {
      current += step;
    } else {
      if (current >= step) current -= step;
    }
    controller.text = current.toString();
    onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Row(
          children: [
            SizedBox(height: 52,),
            AppIconButton(
              size: 24,
              onTap: () => _updateAmount(false),
              child: const Icon(Icons.remove, color: AppColors.primary, size: 18),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Container(
                height: 35,
                decoration: BoxDecoration(
                  color: AppColors.cardBg,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Center(
                  child: TextField(
                    style: textTheme.labelSmall,
                    controller: controller,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    onChanged: (_) => onChanged(),
                    readOnly: true,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding:
                          EdgeInsets.zero,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            AppIconButton(
              size: 24,
              onTap: () => _updateAmount(true),
              child: const Icon(Icons.add, color: AppColors.primary, size: 18),
            ),
          ],
        ),
      ],
    );
  }
}
