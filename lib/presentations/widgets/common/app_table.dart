import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class FooterCell {
  final String text;
  final int flex;

  FooterCell({required this.text, this.flex = 1});
}

class AppTable extends StatelessWidget {
  final List<String> headers;
  final List<List<dynamic>> rows;
  final List<FooterCell>? footer;
  final List<int>? columnFlex; // Column width တွေ သတ်မှတ်ရန် property အသစ်

  const AppTable({
    super.key,
    required this.headers,
    required this.rows,
    this.footer,
    this.columnFlex, // Constructor မှာ ထည့်ပေးပါ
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

          // Rows
          ...rows.asMap().entries.map((entry) {
            int index = entry.key;
            bool isLastRow =
                (index == rows.length - 1) &&
                (footer == null || footer!.isEmpty);

            return _buildRow(
              context,
              entry.value,
              borderColor: borderColor,
              hasBottomBorder: !isLastRow,
              backgroundColor: index.isEven
                  ? AppColors.primary.withValues(alpha: 0.1)
                  : Colors.transparent,
            );
          }),

          // Footer
          if (footer != null && footer!.isNotEmpty)
            _buildFooterRow(context, footer!, borderColor: borderColor),
        ],
      ),
    );
  }

  Widget _buildRow(
    BuildContext context,
    List<dynamic> rowData, {
    bool isHeader = false,
    Color? backgroundColor,
    required Color borderColor,
    bool hasBottomBorder = true,
  }) {
    final textTheme = Theme.of(context).textTheme;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: rowData.asMap().entries.map((entry) {
          // columnFlex ရှိရင် အဲ့ဒီ value ကို ယူမယ်၊ မရှိရင် 1 (Default) သုံးမယ်
          int flexValue = (columnFlex != null && columnFlex!.length > entry.key)
              ? columnFlex![entry.key]
              : 1;

          return Expanded(
            flex: flexValue,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
              decoration: BoxDecoration(
                color: backgroundColor,
                border: Border(
                  left: entry.key > 0
                      ? BorderSide(color: borderColor)
                      : BorderSide.none,
                  bottom: hasBottomBorder
                      ? BorderSide(color: borderColor)
                      : BorderSide.none,
                ),
              ),
              alignment: Alignment.center,
              child: entry.value is Widget
                  ? entry.value
                  : Text(
                      isHeader
                          ? entry.value.toString().tr()
                          : entry.value.toString(),
                      textAlign: TextAlign.center,
                      style: textTheme.bodySmall?.copyWith(
                        fontFamily: isHeader
                            ? ""
                            : GoogleFonts.poppins().fontFamily,
                        fontWeight: isHeader
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

Widget _buildFooterRow(
  BuildContext context,
  List<FooterCell> footerData, {
  required Color borderColor,
}) {
  final textTheme = Theme.of(context).textTheme;
  return IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: footerData.asMap().entries.map((entry) {
        final cell = entry.value;
        return Expanded(
          flex: cell.flex, // Dynamic Flex ပေးလိုက်ပါပြီ
          child: Container(
            padding: const EdgeInsets.all(12),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border(
                left: entry.key > 0
                    ? BorderSide(color: borderColor)
                    : BorderSide.none,
              ),
            ),
            child: Text(
              cell.text.tr(),
              textAlign: TextAlign.center,
              style: textTheme.bodySmall?.copyWith(
                fontFamily: GoogleFonts.poppins().fontFamily,
                fontWeight: entry.key == footerData.length - 1
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ),
        );
      }).toList(),
    ),
  );
}
