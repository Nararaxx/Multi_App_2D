import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CashInOutBtn extends StatelessWidget {
  final IconData? icon;
  final String? imageUrl;
  final String label;
  final VoidCallback? onTap;
  final bool isFlipped;

  const CashInOutBtn({
    super.key,
    this.icon,
    this.imageUrl,
    required this.label,
    required this.onTap,
    required this.isFlipped,
  }) : assert(icon != null || imageUrl != null, 'You must provide either an icon or an imageUrl');

  @override
  Widget build(BuildContext context) {
    Widget iconWidget;
    
    if (imageUrl != null) {
      iconWidget = SvgPicture.asset(
        imageUrl!,
        height: 28,
        width: 28
      );
    } else {
      iconWidget = Icon(
        icon,
        color: Colors.black.withValues(alpha: .8),
        size: 28,
      );
    }

    if (isFlipped) {
      iconWidget = Transform.flip(flipX: true, child: iconWidget);
    }

    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.primary.withValues(alpha: .2)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              iconWidget,
              const SizedBox(height: 8),
              Text(
                label,
                style: textTheme.bodyMedium?.copyWith(color: Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}