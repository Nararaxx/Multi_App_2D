import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildOption(context, label: "မြန်မာ", languageCode: 'my'),
        _buildOption(context, label: "English", languageCode: 'en'),
      ],
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required String label,
    required String languageCode,
  }) {
    final bool isSelected = context.locale.languageCode == languageCode;
    final bool isEnglish = languageCode == 'en';

    return Container(
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.white,
        borderRadius: isEnglish
            ? const BorderRadius.vertical(bottom: Radius.circular(10))
            : BorderRadius.zero,
      ),
      child: ListTile(
        dense: true,
        title: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        onTap: () {
          context.setLocale(Locale(languageCode));
        },
      ),
    );
  }
}
