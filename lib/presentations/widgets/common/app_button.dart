import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

enum AppButtonVariant { filled, outlined, text }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final double? width;
  final double? borderRadius;
  final IconData? startIcon;
  final IconData? endIcon;
  final double? iconSize;
  final bool isLoading;

  const AppButton({
    super.key,
    required this.text,
    this.variant = AppButtonVariant.filled,
    this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.width,
    this.borderRadius,
    this.startIcon,
    this.endIcon,
    this.iconSize,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final double radius = borderRadius ?? 24;
    final Color effectiveForegroundColor =
        foregroundColor ??
        (variant == AppButtonVariant.filled ? Colors.white : AppColors.primary);

    Widget content;
    if (isLoading) {
      content = SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(effectiveForegroundColor),
        ),
      );
    } else {
      content = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (startIcon != null) ...[
            Icon(
              startIcon,
              size: iconSize ?? 18,
              color: effectiveForegroundColor,
            ),
            const SizedBox(width: 8),
          ],
          Text(
            text,
            style: textTheme.labelMedium?.copyWith(
              color: effectiveForegroundColor,
              decoration: variant == AppButtonVariant.text
                  ? TextDecoration.underline
                  : null,
              decorationColor: effectiveForegroundColor,
            ),
          ),
          if (endIcon != null) ...[
            const SizedBox(width: 8),
            Icon(
              endIcon,
              size: iconSize ?? 18,
              color: effectiveForegroundColor,
            ),
          ],
        ],
      );
    }

    Widget button;
    final VoidCallback? handlePress = isLoading ? null : onPressed;

    switch (variant) {
      case AppButtonVariant.filled:
        button = ElevatedButton(
          onPressed: handlePress,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            backgroundColor: backgroundColor ?? AppColors.primary,
            foregroundColor: effectiveForegroundColor,
            disabledBackgroundColor: (backgroundColor ?? AppColors.primary)
                .withValues(alpha: 0.6),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
          child: content,
        );
        break;

      case AppButtonVariant.outlined:
        button = OutlinedButton(
          onPressed: handlePress,
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            backgroundColor: backgroundColor ?? Colors.white,
            foregroundColor: effectiveForegroundColor,
            side: BorderSide(
              color:
                  borderColor ?? effectiveForegroundColor.withValues(alpha: .2),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
          child: content,
        );
        break;

      case AppButtonVariant.text:
        button = TextButton(
          onPressed: handlePress,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            foregroundColor: effectiveForegroundColor,
            splashFactory: NoSplash.splashFactory,
            overlayColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
          child: content,
        );
        break;
    }

    return width != null
        ? SizedBox(width: width, height: 40, child: button)
        : SizedBox(height: 40, child: button);
  }
}
