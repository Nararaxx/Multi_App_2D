import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/threed_calendar_model.dart';
import 'package:base_2d3d_kit/presentations/screens/calendar/widgets/result_popup.dart';
import 'package:base_2d3d_kit/providers/threed/threed_calendar_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

class Calendar3DView extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final calendarState = ref.watch(threedCalendarProvider);

    DateTime now = DateTime.now();
    final DateTime today = DateTime.now();
    int currentMonth = now.month;
    int currentYear = now.year;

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

          calendarState.when(
            data: (calendarDataList) {
              return _buildCalendarGrid(
                context,
                calendarDataList,
                months,
                currentMonth,
                currentYear,
                textTheme,
                isLoading: false,
              );
            },
            error: (error, stackTrace) => Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  'Error: ဒေတာယူ၍မရပါသဖြင့် နောက်မှပြန်ကြိုးစားပါ။',
                  style: _getPoppinsStyle(
                    textTheme.bodyMedium,
                    color: Colors.red,
                  ),
                ),
              ),
            ),
            loading: () {
              return Skeletonizer(
                enabled: true,
                child: _buildCalendarGrid(
                  context,
                  [],
                  months,
                  currentMonth,
                  currentYear,
                  textTheme,
                  isLoading: true,
                ),
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildCalendarGrid(
    BuildContext context,
    List<ThreedCalendarDataModel> calendarDataList,
    List<String> months,
    int currentMonth,
    int currentYear,
    TextTheme textTheme, {
    required bool isLoading,
  }) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.65,
      ),
      itemCount: 12,
      itemBuilder: (context, index) {
        int targetMonthNum = index + 1;
        bool isPastOrCurrent = targetMonthNum <= currentMonth;

        final monthData = calendarDataList.any((e) => e.month == targetMonthNum)
            ? calendarDataList.firstWhere((e) => e.month == targetMonthNum)
            : null;

        final luckyNumbers = monthData?.luckyNumberList ?? [];

        final firstNum =
            (luckyNumbers.isNotEmpty && luckyNumbers[0].luckyNumber != null)
            ? luckyNumbers[0].luckyNumber!
            : "- -";

        final secondNum =
            (luckyNumbers.length > 1 && luckyNumbers[1].luckyNumber != null)
            ? luckyNumbers[1].luckyNumber!
            : "- -";

        final bool hasValidNumbers = luckyNumbers.any(
          (item) => item.luckyNumber != null,
        );

        return GestureDetector(
          onTap: (isPastOrCurrent && !isLoading && hasValidNumbers)
              ? () => _show3DResultPopup(
                  context,
                  months[index],
                  currentYear,
                  luckyNumbers,
                )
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
                  isLoading ? "999" : (isPastOrCurrent ? firstNum : "- -"),
                  style: _getPoppinsStyle(
                    textTheme.bodyMedium,
                    color: (isPastOrCurrent && firstNum != "- -")
                        ? AppColors.primary
                        : Colors.grey.shade300,
                  ),
                ),
                Text(
                  isLoading ? "999" : (isPastOrCurrent ? secondNum : "- -"),
                  style: _getPoppinsStyle(
                    textTheme.bodyMedium,
                    color: (isPastOrCurrent && secondNum != "- -")
                        ? AppColors.primary
                        : Colors.grey.shade300,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _show3DResultPopup(
    BuildContext context,
    String month,
    int year,
    List<ThreedLuckyNumberModel> luckyNumbers,
  ) {
    final validItems = luckyNumbers
        .where((item) => item.luckyNumber != null)
        .toList();

    if (validItems.isEmpty) return;

    showDialog(
      context: context,
      builder: (context) => ResultPopup(
        title: "$month $year Result",
        items: validItems.map((item) {
          return ResultItem(item.betDate ?? "Result Date", item.luckyNumber!);
        }).toList(),
      ),
    );
  }
}
