import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/payment_account_card.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_icon_button.dart';
import 'package:base_2d3d_kit/providers/payment_method_provider.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/saved_account.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import '../utils/dashed_border_painter.dart';

class SavedAccountsList extends ConsumerWidget {
  final List<SavedAccount> accounts;
  final String? selectedAccountNumber;
  final Function(SavedAccount) onSelect;
  final Function(SavedAccount) onDeleteAccount;
  final VoidCallback onAddAccount;

  const SavedAccountsList({
    super.key,
    required this.accounts,
    required this.onSelect,
    required this.onDeleteAccount,
    required this.onAddAccount,
    this.selectedAccountNumber,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final paymentMethodsState = ref.watch(paymentMethodProvider);

    if (accounts.isEmpty) {
      return _buildEmptyAccountPlaceholder(textTheme);
    }

    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: accounts.length + 1,
        itemBuilder: (context, index) {
          if (index == accounts.length) {
            return AppIconButton(
              size: 25,
              onTap: onAddAccount,
              child: Icon(
                PhosphorIcons.plus(PhosphorIconsStyle.bold),
                color: AppColors.primary,
                size: 16,
              ),
            );
          }
          final account = accounts[index];
          bool isSelected = selectedAccountNumber == account.number;

          String bankImgUrl = "";
          paymentMethodsState.whenData((state) {
            final match = state.paymentMethods.firstWhere(
              (element) => element.id.toString() == account.method,
              orElse: () => state.paymentMethods.first,
            );
            bankImgUrl = match.imgUrl;
          });

          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => onSelect(account),
              child: SizedBox(
                width: 250,
                child: Opacity(
                  opacity: isSelected ? 1.0 : 0.6,
                  child: PaymentAccountCard(
                    accountName: account.name,
                    accountNumber: account.number,
                    imageUrl: bankImgUrl,
                    showCopy: false,
                    onDelete: () => onDeleteAccount(account),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyAccountPlaceholder(TextTheme textTheme) {
    return GestureDetector(
      onTap: onAddAccount,
      child: CustomPaint(
        painter: DashedBorderPainter(
          color: AppColors.primary.withValues(alpha: 0.2),
          dashWidth: 6,
          dashSpace: 4,
          borderRadius: 12,
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(PhosphorIcons.upload(), size: 24, color: Colors.grey),
              const SizedBox(height: 8),
              Text(
                "empty_acc".tr(),
                style: textTheme.labelSmall?.copyWith(
                  color: Colors.black.withValues(alpha: .5),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 32,
                child: AppButton(
                  text: "upload_acc".tr(),
                  width: 150,
                  onPressed: onAddAccount,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
