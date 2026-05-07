import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/screens/calendar/widgets/result_popup.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Calendar3DView extends StatelessWidget {
  const Calendar3DView({super.key});

  TextStyle _getPoppinsStyle(
    TextStyle? baseStyle, {
    Color? color,
    FontWeight? fontWeight,
    double? fontSize,
  }) {
    return GoogleFonts.poppins(
      textStyle: baseStyle?.copyWith(
        color: color,
        fontWeight: fontWeight,
        fontSize: fontSize,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    final DateTime today = DateTime.now();
    int currentMonth = now.month;

    final months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];

    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.primary.withValues(alpha: .15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20.0, top: 20, bottom: 4),
            child: Text(
              "today".tr(),
              style: _getPoppinsStyle(
                textTheme.bodyMedium,
                color: Colors.black54,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              DateFormat('EEE, MMMM d').format(today),
              style: _getPoppinsStyle(
                textTheme.titleLarge,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Divider(color: AppColors.primary.withValues(alpha: .1), thickness: 1),
          const SizedBox(height: 12),

          // 3D Calendar Grid
          GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            shrinkWrap:
                true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.65,
            ),
            itemCount: 12,
            itemBuilder: (context, index) {
              bool isPastOrCurrent = (index + 1) <= currentMonth;

              return GestureDetector(
                onTap: isPastOrCurrent
                    ? () => _show3DResultPopup(context, months[index])
                    : null,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.1),
                    ),
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        months[index],
                        style: _getPoppinsStyle(
                          textTheme.bodySmall,
                          color: Colors.black.withValues(alpha: .5),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isPastOrCurrent ? "425" : "- -",
                        style: _getPoppinsStyle(
                          textTheme.bodyMedium,
                          color: isPastOrCurrent
                              ? AppColors.primary
                              : Colors.grey.shade300,
                        ),
                      ),
                      Text(
                        isPastOrCurrent ? "756" : "- -",
                        style: _getPoppinsStyle(
                          textTheme.bodyMedium,
                          color: isPastOrCurrent
                              ? AppColors.primary
                              : Colors.grey.shade300,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _show3DResultPopup(BuildContext context, String month) {
    showDialog(
      context: context,
      builder: (context) => ResultPopup(
        title: "$month 2026 Result",
        items: [
          ResultItem("1 $month 2026", "455"),
          ResultItem("30 $month 2026", "455"),
        ],
      ),
    );
  }
}
