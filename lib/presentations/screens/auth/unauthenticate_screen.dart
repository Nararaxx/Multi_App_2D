import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class UnauthenticatedScreen extends StatelessWidget {
  final String title;
  final String message;
  final String? appbarTitle;
  final VoidCallback? onBackPress;

  const UnauthenticatedScreen({
    super.key,
    this.title = "Login Required",
    this.message = "ဤကဏ္ဍကို အသုံးပြုရန် အကောင့်ဝင်ရန် လိုအပ်ပါသည်။",
    this.appbarTitle,
    this.onBackPress,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: (appbarTitle != null && onBackPress != null)
          ? MyAppbar(title: appbarTitle, onBackPress: onBackPress)
          : null,
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                PhosphorIcons.keyhole(PhosphorIconsStyle.duotone),
                size: 80,
                color: AppColors.primary.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 24),
              Text(
                title.tr(),
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                message.tr(),
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(height: 1.6),
              ),
              const SizedBox(height: 32),

              // Login Button
              AppButton(
                text: "to_login".tr(),
                onPressed: () => context.go("/login"),
              ),

              const SizedBox(height: 12),

              AppButton(
                text: "back_to_home".tr(),
                width: double.infinity,
                variant: AppButtonVariant.outlined,
                onPressed: () => context.go("/home"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
