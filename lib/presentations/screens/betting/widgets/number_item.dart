import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/data/local/tables/threed_number.dart';
import 'package:flutter/material.dart';

class NumberItem extends StatelessWidget {
  final String number;
  final BetNumberStatus status;
  final bool isSelected;
  final VoidCallback onTap;

  const NumberItem({
    super.key,
    required this.number,
    required this.status,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final backgroundColor = isSelected ? AppColors.primary : AppColors.cardBg;

    final borderColor = isSelected
        ? Colors.transparent
        : (status == BetNumberStatus.activated
              ? AppColors.primary.withValues(alpha: .2)
              : Colors.black.withValues(alpha: .1));

    final contentColor = isSelected
        ? Colors.white
        : (status == BetNumberStatus.activated
              ? AppColors.primary
              : Colors.black.withValues(alpha: .3));

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              number,
              style: textTheme.labelSmall?.copyWith(
                color: contentColor,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              height: 1,
              width: 15,
              color: isSelected
                  ? Colors.white.withValues(alpha: 0.6)
                  : contentColor,
            ),
          ],
        ),
      ),
    );
  }
}
