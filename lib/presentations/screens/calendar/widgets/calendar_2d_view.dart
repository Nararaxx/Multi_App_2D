import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/twod_calendar_data_model.dart';
import 'package:base_2d3d_kit/presentations/screens/calendar/widgets/result_popup.dart';
import 'package:base_2d3d_kit/providers/twod/twod_calendar_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

class Calendar2DView extends ConsumerStatefulWidget {
  const Calendar2DView({super.key});

  @override
  ConsumerState<Calendar2DView> createState() => _Calendar2DViewState();
}

class _Calendar2DViewState extends ConsumerState<Calendar2DView> {
  DateTime _focusedDay = DateTime.now();
  final DateTime _today = DateTime.now();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchDataForFocusedMonth();
    });
  }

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

  String _formatMonthParam(DateTime date) {
    final monthStr = date.month < 10 ? '0${date.month}' : '${date.month}';
    return '${date.year}-$monthStr';
  }

  String _formatDateParam(DateTime date) {
    final monthStr = date.month < 10 ? '0${date.month}' : '${date.month}';
    final dayStr = date.day < 10 ? '0${date.day}' : '${date.day}';
    return '${date.year}-$monthStr-$dayStr';
  }

  void _fetchDataForFocusedMonth() {
    final monthStr = _formatMonthParam(_focusedDay);
    ref.read(twodCalendarProvider.notifier).fetchCalendarByMonth(monthStr);
  }

  void _changeMonth(int increment) {
    setState(() {
      _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + increment);
    });
    _fetchDataForFocusedMonth();
  }

  // Cupertino Month/Year Picker Popup ကို ပြသမည့် Function
  void _showMonthYearPicker(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    DateTime tempSelectedDate = _focusedDay;

    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => Container(
        height: 320,
        color: Colors.white,
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: .05),
                border: Border(
                  bottom: BorderSide(
                    color: AppColors.primary.withValues(alpha: .2),
                    width: 0.5,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CupertinoButton(
                    child: Text(
                      'can_btn'.tr(),
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.black.withValues(alpha: .5),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  CupertinoButton(
                    child: Text('done'.tr(), style: textTheme.bodySmall),
                    onPressed: () {
                      setState(() {
                        _focusedDay = tempSelectedDate;
                      });
                      _fetchDataForFocusedMonth();
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: CupertinoTheme(
                data: CupertinoThemeData(
                  textTheme: CupertinoTextThemeData(
                    dateTimePickerTextStyle: textTheme.bodyLarge,
                  ),
                ),
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.monthYear,
                  initialDateTime: _focusedDay,
                  maximumDate: DateTime(_today.year + 5, 12),
                  minimumDate: DateTime(_today.year - 5, 1),
                  onDateTimeChanged: (DateTime newDate) {
                    tempSelectedDate = newDate;
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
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
            padding: const EdgeInsets.only(left: 14.0, top: 12),
            child: Text(
              "today".tr(),
              style: _getPoppinsStyle(
                textTheme.bodySmall,
                color: Colors.black54,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Text(
              DateFormat('EEE, MMMM d').format(_today),
              style: _getPoppinsStyle(
                textTheme.bodyMedium,
                color: AppColors.primary,
                fontWeight: FontWeight.bold
              ),
            ),
          ),
          const SizedBox(height: 4),
          Divider(color: AppColors.primary.withValues(alpha: .1), thickness: 1),
          const SizedBox(height: 8),
          _buildCalendarHeader(context),
          const SizedBox(height: 16),
          _buildDaysOfWeek(context),
          const SizedBox(height: 8),

          ref
              .watch(twodCalendarProvider)
              .when(
                data: (calendarData) =>
                    _buildCalendarGrid(calendarData, isLoading: false),
                error: (err, stack) => SizedBox(
                  height: 200,
                  child: Center(child: Text("Error: $err")),
                ),
                loading: () => Skeletonizer(
                  enabled: true,
                  child: _buildCalendarGrid(
                    _generateDummyData(),
                    isLoading: true,
                  ),
                ),
              ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildCalendarHeader(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => _showMonthYearPicker(context),
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  DateFormat('MMMM yyyy').format(_focusedDay),
                  style: _getPoppinsStyle(
                    textTheme.bodySmall,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  PhosphorIcons.caretDown(PhosphorIconsStyle.fill),
                  color: AppColors.primary,
                  size: 18,
                ),
              ],
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () => _changeMonth(-1),
                child: Icon(
                  PhosphorIcons.caretDown(PhosphorIconsStyle.fill),
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () => _changeMonth(1),
                child: Icon(
                  PhosphorIcons.caretUp(PhosphorIconsStyle.fill),
                  color: AppColors.primary,
                  size: 18,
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

  Widget _buildCalendarGrid(
    List<TwodCalendarDataModel> calendarData, {
    required bool isLoading,
  }) {
    final textTheme = Theme.of(context).textTheme;
    final daysInMonth = DateUtils.getDaysInMonth(
      _focusedDay.year,
      _focusedDay.month,
    );

    final firstDayOfMonth = DateTime(_focusedDay.year, _focusedDay.month, 1);
    final offset = firstDayOfMonth.weekday % 7;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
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

        bool isFuture = isLoading ? false : dateAtCell.isAfter(_today);

        final String formattedCellDate = _formatDateParam(dateAtCell);
        final dayData = calendarData.firstWhere(
          (element) => element.betDate == formattedCellDate,
          orElse: () => TwodCalendarDataModel(
            betDate: formattedCellDate,
            lucyNumberList: [],
          ),
        );

        final bool isActive = !isFuture && dayData.lucyNumberList.isNotEmpty;

        final firstItem = dayData.lucyNumberList.isNotEmpty
            ? dayData.lucyNumberList[0]
            : null;

        final secondItem = dayData.lucyNumberList.length > 1
            ? dayData.lucyNumberList[1]
            : null;

        final firstNum = firstItem?.luckyNumber ?? "- -";
        final secondNum = secondItem?.luckyNumber ?? "- -";

        return GestureDetector(
          onTap: isActive && !isLoading
              ? () => _showResultPopup(context, dateAtCell, dayData)
              : null,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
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
                  isFuture ? "- -" : firstNum,
                  style: _getPoppinsStyle(
                    textTheme.labelSmall,
                    color: isActive && firstNum != "- -"
                        ? AppColors.primary
                        : Colors.black.withValues(alpha: .3),
                  ),
                ),
                Text(
                  isFuture ? "- -" : secondNum,
                  style: _getPoppinsStyle(
                    textTheme.labelSmall,
                    color: isActive && secondNum != "- -"
                        ? AppColors.primary
                        : Colors.black.withValues(alpha: .3),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<TwodCalendarDataModel> _generateDummyData() {
    return List.generate(31, (index) {
      final dayStr = (index + 1) < 10 ? '0${index + 1}' : '${index + 1}';
      return TwodCalendarDataModel(
        betDate: '${_focusedDay.year}-${_focusedDay.month}-$dayStr',
        lucyNumberList: [
          TwodLuckyNumberModel(betTime: '12:01 PM', luckyNumber: '99'),
          TwodLuckyNumberModel(betTime: '04:30 PM', luckyNumber: '00'),
        ],
      );
    });
  }

  void _showResultPopup(
    BuildContext context,
    DateTime date,
    TwodCalendarDataModel dayData,
  ) {
    final popupItems = dayData.lucyNumberList.map((item) {
      return ResultItem(item.betTime, item.luckyNumber ?? "- -");
    }).toList();

    showDialog(
      context: context,
      builder: (context) => ResultPopup(
        title: "${DateFormat('d MMM yyyy').format(date)} Result",
        items: popupItems.isEmpty
            ? [
                ResultItem("${"morning".tr()} (12:01 PM)", "- -"),
                ResultItem("${"evening".tr()} (4:30 PM)", "- -"),
              ]
            : popupItems,
      ),
    );
  }
}
