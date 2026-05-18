import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TwodGridItem extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const TwodGridItem({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.primary.withValues(alpha: .2),
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF19548E),
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}