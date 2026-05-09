import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/payment_account_card.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/saved_account.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import '../utils/dashed_border_painter.dart';

class SavedAccountsList extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    if (accounts.isEmpty) {
      return _buildEmptyAccountPlaceholder(textTheme);
    }

    return SizedBox(
      height: 85,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: accounts.length + 1,
        itemBuilder: (context, index) {
          if (index == accounts.length) return _buildAddMoreButton();

          final account = accounts[index];
          bool isSelected = selectedAccountNumber == account.number;

          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => onSelect(account),
              child: SizedBox(
                width: 250,
                child: Opacity(
                  opacity: isSelected ? 1.0 : 0.7,
                  child: PaymentAccountCard(
                    accountName: account.name,
                    accountNumber: account.number,
                    imageUrl: "",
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
              Icon(PhosphorIcons.upload(), size: 30, color: Colors.grey),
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

  Widget _buildAddMoreButton() {
    return InkWell(
      onTap: onAddAccount,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 60,
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
        ),
        child: Icon(PhosphorIcons.plus(), color: AppColors.primary),
      ),
    );
  }
}
