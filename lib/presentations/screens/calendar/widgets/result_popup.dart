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

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 12),
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    textStyle: textTheme.bodyLarge?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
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
            const SizedBox(height: 12),

            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.6,
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: .2),
                    width: 1,
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(items.length, (index) {
                      final item = items[index];
                      final formattedLabel = _formatLabelToTime(item.label);
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    formattedLabel,
                                    style: GoogleFonts.poppins(
                                      textStyle: textTheme.bodyMedium,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 8),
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _formatLabelToTime(String rawLabel) {
  var formattedLabel = "";
  if (rawLabel.isEmpty) return rawLabel;
  if (rawLabel == "TWELVE_ZERO_ONE") {
    formattedLabel = "12:01 PM";
  } else if (rawLabel == "FOUR_THIRTY") {
    formattedLabel = "4:30 PM";
  } else if (rawLabel == "TWO") {
    formattedLabel = "2:00 PM";
  } else if (rawLabel == "NINE_THIRTY") {
    formattedLabel = "9:30 AM";
  } else {
    formattedLabel = rawLabel;
  }
  return formattedLabel;
}

class ResultItem {
  final String label;
  final String value;
  ResultItem(this.label, this.value);
}
