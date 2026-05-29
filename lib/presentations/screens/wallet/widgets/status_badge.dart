import 'package:flutter/material.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final normalizedStatus = status.trim().toUpperCase();

    final Color backgroundColor;
    final IconData iconData;
    final String displayStyleText;

    switch (normalizedStatus) {
      case 'SUCCESS':
        backgroundColor = AppColors.success;
        iconData = Icons.check_circle_outline;
        displayStyleText = 'Accept';
        break;

      case 'PENDING':
        backgroundColor = Colors.black.withValues(alpha: .6);
        iconData = Icons.access_time;
        displayStyleText = 'Pending';
        break;

      case 'REJECT':
      case 'REJECTED':
      case 'FAILED':
        backgroundColor = AppColors.error;
        iconData = Icons.cancel_outlined;
        displayStyleText = 'Reject';
        break;

      default:
        backgroundColor = Colors.grey;
        iconData = Icons.help_outline;
        displayStyleText = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(iconData, color: Colors.white, size: 14),
          const SizedBox(width: 4),
          Text(
            displayStyleText,
            style: textTheme.labelSmall?.copyWith(
              color: Colors.white,
              fontSize: 10,
              fontFamily: GoogleFonts.poppins().fontFamily,
            ),
          ),
        ],
      ),
    );
  }
}
