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
  final double? borderRadius; // တိုးလိုက်တဲ့ field

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.variant = AppButtonVariant.filled,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.width,
    this.borderRadius, // constructor မှာ ထည့်လိုက်ပါတယ်
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    // Radius value ကို variable တစ်ခုထဲ သိမ်းထားပါမယ်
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
            foregroundColor: foregroundColor ?? Colors.blue,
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
    }

    // Wrap in SizedBox if width is provided
    return width != null ? SizedBox(width: width, child: button) : button;
  }
}