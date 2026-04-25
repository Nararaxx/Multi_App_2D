import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

enum AppButtonVariant { filled, outlined, text }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final AppButtonVariant variant;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final double? width;
  final double? borderRadius;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.variant = AppButtonVariant.filled,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.width,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final double radius = borderRadius ?? 12;

    Widget button;
    switch (variant) {
      case AppButtonVariant.filled:
        button = ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.primary,
            foregroundColor: foregroundColor ?? Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
          child: Text(
            text,
            style: textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: foregroundColor ?? Colors.white,
            ),
          ),
        );
        break;

      case AppButtonVariant.outlined:
        button = OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: foregroundColor ?? Colors.blue,
            side: BorderSide(color: borderColor ?? Colors.blue),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
          child: Text(
            text,
            style: textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: foregroundColor ?? Colors.white,
            ),
          ),
        );
        break;

      case AppButtonVariant.text:
        button = TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            foregroundColor: foregroundColor ?? AppColors.primaryDark,
            splashFactory: NoSplash.splashFactory,
            overlayColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
          child: Text(
            text,
            style: textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: foregroundColor ?? Colors.blue,
              // Underline ထည့်ခြင်း
              decoration: TextDecoration.underline,
              // Underline အရောင်ကို စာသားအရောင်နဲ့ တူအောင် ထားခြင်း
              decorationColor: foregroundColor ?? Colors.blue,
            ),
          ),
        );
        break;
    }

    // Wrap in SizedBox if width is provided
    return width != null ? SizedBox(width: width, child: button) : button;
  }
}