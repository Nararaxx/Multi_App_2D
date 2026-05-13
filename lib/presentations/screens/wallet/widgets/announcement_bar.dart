import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AnnouncementBar extends StatelessWidget {
  final String message;
  final String? trailingText;
  final IconData? icon;
  final Color? backgroundColor;

  const AnnouncementBar({
    super.key,
    required this.message,
    this.trailingText,
    this.icon,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.hightlight,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // Icon ပါမှ ပြပေးမည့် logic
          if (icon != null) ...[
            Transform.flip(
              flipX: true,
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
          ],

          Expanded(
            child: Text(
              message,
              style: textTheme.labelSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // အကယ်၍ value (ဥပမာ- 1000 ကျပ်) ပါလာခဲ့ရင် ညာဘက်မှာ ပြပေးမယ်
          if (trailingText != null)
            Text(
              trailingText!,
              style: textTheme.labelSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
        ],
      ),
    );
  }
}
