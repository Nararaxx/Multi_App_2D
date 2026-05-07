import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ResultPopup extends StatelessWidget {
  final String title;
  final List<ResultItem> items;

  const ResultPopup({super.key, required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AlertDialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      titlePadding: const EdgeInsets.fromLTRB(20, 12, 12, 0),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              textStyle: textTheme.bodyLarge?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600
              ),
            ),
          ),
          AppIconButton(
            size: 32,
            onTap: () => Navigator.pop(context),
            child: Icon(
              PhosphorIcons.x(PhosphorIconsStyle.bold),
              color: AppColors.primary,
              size: 16,
            ),
          ),
        ],
      ),
      contentPadding: const EdgeInsets.all(12),
      content: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: .2),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(items.length, (index) {
            final item = items[index];
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item.label,
                        style: GoogleFonts.poppins(
                          textStyle: textTheme.bodyMedium?.copyWith(
                          ),
                        ),
                      ),
                      Text(
                        item.value,
                        style: GoogleFonts.poppins(
                          textStyle: textTheme.bodyMedium?.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (index != items.length - 1)
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.primary.withValues(alpha: .1),
                  ),
              ],
            );
          }),
        ),
      ),
    );
  }
}

class ResultItem {
  final String label;
  final String value;
  ResultItem(this.label, this.value);
}