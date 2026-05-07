import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTable extends StatelessWidget {
  final List<String> headers;
  final List<List<String>> rows;
  final List<String> footer;

  const AppTable({
    super.key,
    required this.headers,
    required this.rows,
    required this.footer,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = AppColors.primary.withValues(alpha: 0.3);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(10),
        color: AppColors.cardBg,
      ),
      child: Column(
        children: [
          // Header
          _buildRow(context, headers, isHeader: true, borderColor: borderColor),

          ...rows.asMap().entries.map((entry) {
            int index = entry.key;
            return _buildRow(
              context,
              entry.value,
              borderColor: borderColor,
              backgroundColor: index.isEven
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : Colors.transparent,
            );
          }),

          // Footer
          _buildFooterRow(context, footer, borderColor: borderColor),
        ],
      ),
    );
  }

  Widget _buildRow(
    BuildContext context,
    List<String> rowData, {
    bool isHeader = false,
    Color? backgroundColor,
    required Color borderColor,
  }) {
    final textTheme = Theme.of(context).textTheme;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: rowData.asMap().entries.map((entry) {
          return Expanded(
            flex: entry.key == 0 ? 1 : 2,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: backgroundColor,
                border: Border(
                  left: entry.key > 0
                      ? BorderSide(color: borderColor)
                      : BorderSide.none,
                  bottom: BorderSide(color: borderColor),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                isHeader ? entry.value.tr() : entry.value,
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(
                  fontFamily: isHeader ? "" : GoogleFonts.poppins().fontFamily,
                  fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFooterRow(
    BuildContext context,
    List<String> footerData, {
    required Color borderColor,
  }) {
    final textTheme = Theme.of(context).textTheme;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.all(12),
              alignment: Alignment.center,
              child: Text(
                footerData[0].tr(),
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(
                  fontFamily: GoogleFonts.poppins().fontFamily,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(12),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border(left: BorderSide(color: borderColor)),
              ),
              child: Text(
                footerData[1],
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(
                  fontFamily: GoogleFonts.poppins().fontFamily,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
