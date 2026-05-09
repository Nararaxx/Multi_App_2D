import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class AnnouncementBar extends StatelessWidget {
  final String message;
  const AnnouncementBar({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.hightlight,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Transform.flip(
            flipX: true,
            child: Icon(
              PhosphorIcons.megaphone(),
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: textTheme.labelSmall?.copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
