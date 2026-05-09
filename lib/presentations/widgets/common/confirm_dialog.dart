import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';

class ConfirmDialog extends StatelessWidget {
  final String title;
  final String message;
  final String? confirmText;
  final String? cancelText;
  final VoidCallback? onConfirm;
  final IconData? icon;
  final Color? confirmColor;

  const ConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    this.onConfirm,
    this.confirmText,
    this.cancelText,
    this.icon,
    this.confirmColor,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 12),
      elevation: 0,
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: (confirmColor ?? AppColors.primary).withValues(
                    alpha: 0.1,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: confirmColor ?? AppColors.primary,
                ),
              ),
              const SizedBox(height: 20),
            ],
            Text(
              title,
              style: textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: textTheme.bodySmall?.copyWith(height: 1.5),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            if (onConfirm != null) ...[
              SizedBox(
                height: 36,
                child: AppButton(
                  text: confirmText ?? "con_btn".tr(),
                  variant: AppButtonVariant.filled,
                  backgroundColor: confirmColor ?? AppColors.primary,
                  onPressed: () {
                    Navigator.pop(context);
                    onConfirm!();
                  },
                ),
              ),
              const SizedBox(height: 8),
            ],
            if (cancelText != null)
              SizedBox(
                height: 36,
                child: AppButton(
                  text: cancelText!,
                  width: double.infinity,
                  variant: AppButtonVariant.outlined,
                  foregroundColor: AppColors.primary,
                  onPressed: () => Navigator.pop(context),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
