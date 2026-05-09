import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/render_image.dart';
class PaymentAccountCard extends StatelessWidget {
  final String? accountName;
  final String? accountNumber;
  final String? imageUrl;
  final bool? showCopy;
  final VoidCallback? onDelete;

  const PaymentAccountCard({
    super.key,
    this.accountName,
    this.accountNumber,
    this.imageUrl,
    this.showCopy = true,
    this.onDelete,
  });

  void _copyToClipboard(BuildContext context) {
    Clipboard.setData(ClipboardData(text: accountNumber ?? ""));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "copy".tr(),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          RenderImage(
            imageUrl: imageUrl ?? "",
            height: 50,
            width: 50,
            borderRadius: 10,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(accountName ?? "-", style: textTheme.headlineSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text(
                  accountNumber ?? "-",
                  style: textTheme.bodySmall?.copyWith(
                    color: Colors.black.withValues(alpha: .5),
                  ),
                ),
              ],
            ),
          ),
          if (showCopy == true)
            IconButton(
              onPressed: () => _copyToClipboard(context),
              icon: Icon(PhosphorIcons.clipboardText(), size: 20, color: AppColors.primary),
            ),
          if (onDelete != null)
            IconButton(
              onPressed: onDelete,
              icon: Icon(PhosphorIcons.x(), size: 14, color: AppColors.error),
            ),
        ],
      ),
    );
  }
}