import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/providers/connectivity_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class NoInternetBanner extends ConsumerWidget {
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;

  const NoInternetBanner({
    super.key,
    this.padding = const EdgeInsets.all(12),
    this.margin = const EdgeInsets.all(12),
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final displayStatus = ref.watch(connectivityDisplayProvider);

    if (displayStatus == null) return const SizedBox.shrink();

    final isOffline = displayStatus == InternetStatus.disconnected;

    return AnimatedContainer(
      padding: padding,
      margin: margin,
      duration: const Duration(milliseconds: 500),
      curve: Curves.fastOutSlowIn,
      decoration: BoxDecoration(
        border: Border.all(
          color: isOffline ? AppColors.error.withValues(alpha: .3) : AppColors.success.withValues(alpha: .3),
          width: 1,
        ),
        color: isOffline
            ? AppColors.error.withValues(alpha: .1)
            : AppColors.success.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(
            isOffline ? PhosphorIconsRegular.wifiSlash : PhosphorIconsRegular.wifiHigh,
            color: isOffline ? AppColors.error : AppColors.success,
            size: 22,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isOffline
                      ? "no_internet_title".tr()
                      : "connection_restored".tr(),
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isOffline ? AppColors.error : AppColors.success,
                  ),
                ),
                SizedBox(height: 4,),
                Text(
                  isOffline ? "no_internet_des".tr() : "back_online_des".tr(),
                  style: textTheme.labelSmall?.copyWith(
                    height: 1.5,
                    color: isOffline ? AppColors.error : AppColors.success,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
