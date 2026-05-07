import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/screens/calendar/widgets/result_popup.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class Calendar2DView extends StatefulWidget {
  const Calendar2DView({super.key});

  @override
  State<Calendar2DView> createState() => _Calendar2DViewState();
}

class _Calendar2DViewState extends State<Calendar2DView> {
  DateTime _focusedDay = DateTime.now();
  final DateTime _today = DateTime.now();

  // Common Text Style with Poppins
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

  void _changeMonth(int increment) {
    setState(() {
      _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + increment);
    });
  }

  @override
  Widget build(BuildContext context) {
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
              DateFormat('EEE, MMMM d').format(_today),
              style: _getPoppinsStyle(
                textTheme.titleLarge,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Divider(color: AppColors.primary.withValues(alpha: .1), thickness: 1),
          const SizedBox(height: 8),
          _buildCalendarHeader(context),
          const SizedBox(height: 16),
          _buildDaysOfWeek(context),
          const SizedBox(height: 8),
          Expanded(child: _buildCalendarGrid()),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildCalendarHeader(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            DateFormat('MMMM yyyy').format(_focusedDay),
            style: _getPoppinsStyle(textTheme.bodyLarge, color: Colors.black87),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () => _changeMonth(-1),
                child: Icon(
                  PhosphorIcons.caretDown(PhosphorIconsStyle.fill),
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () => _changeMonth(1),
                child: Icon(
                  PhosphorIcons.caretUp(PhosphorIconsStyle.fill),
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDaysOfWeek(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final days = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: days
          .map(
            (d) => SizedBox(
              width: 40,
              child: Center(
                child: Text(
                  d,
                  style: _getPoppinsStyle(
                    textTheme.bodyMedium,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildCalendarGrid() {
    final textTheme = Theme.of(context).textTheme;
    final daysInMonth = DateUtils.getDaysInMonth(
      _focusedDay.year,
      _focusedDay.month,
    );

    final firstDayOfMonth = DateTime(_focusedDay.year, _focusedDay.month, 1);
    final offset = firstDayOfMonth.weekday % 7;

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: 0.58,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      itemCount: daysInMonth + offset,
      itemBuilder: (context, index) {
        if (index < offset) return const SizedBox.shrink();

        int day = index - offset + 1;
        DateTime dateAtCell = DateTime(
          _focusedDay.year,
          _focusedDay.month,
          day,
        );
        bool isFuture = dateAtCell.isAfter(_today);

        return GestureDetector(
          onTap: isFuture ? null : () => _showResultPopup(context, dateAtCell),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.2),
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "$day",
                  style: _getPoppinsStyle(
                    textTheme.bodySmall,
                    color: Colors.black.withValues(alpha: .5),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isFuture ? "- -" : "45",
                  style: _getPoppinsStyle(
                    textTheme.labelSmall,
                    color: isFuture ? Colors.black.withValues(alpha: .5) : AppColors.primary,
                  ),
                ),
                Text(
                  isFuture ? "- -" : "76",
                  style: _getPoppinsStyle(
                    textTheme.labelSmall,
                    color: isFuture ? Colors.black.withValues(alpha: .5) : AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showResultPopup(BuildContext context, DateTime date) {
    showDialog(
      context: context,
      builder: (context) => ResultPopup(
        title: "${DateFormat('d MMM yyyy').format(date)} Result",
        items: [
          ResultItem("${"morning".tr()} (12:01 PM)", "45"),
          ResultItem("${"evening".tr()} (4:30 PM)", "76"),
        ],
      ),
    );
  }
}
