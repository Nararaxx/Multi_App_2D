import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';

class AppDateTimePicker {
  static void show(
    BuildContext context, {
    required DateTime initialDateTime,
    required Function(DateTime) onDateTimeChanged,
    DateTime? maximumDate,
    DateTime? minimumDate,
  }) {
    final textTheme = Theme.of(context).textTheme;
    
    // Temporary variable to hold selection until "Done" is pressed
    DateTime selectedDateTime = initialDateTime;

    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => Container(
        height: 320,
        color: Colors.white,
        child: Column(
          children: [
            // Header Bar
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
                      onDateTimeChanged(selectedDateTime);
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
            // Picker
            Expanded(
              child: CupertinoTheme(
                data: CupertinoThemeData(
                  textTheme: CupertinoTextThemeData(
                    dateTimePickerTextStyle: textTheme.bodySmall,
                  ),
                ),
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.dateAndTime,
                  use24hFormat: false,
                  initialDateTime: initialDateTime,
                  maximumDate: maximumDate ?? DateTime.now(),
                  minimumDate: minimumDate,
                  onDateTimeChanged: (DateTime newDate) {
                    selectedDateTime = newDate;
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}