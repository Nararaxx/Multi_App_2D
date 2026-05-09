import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  bool _isBalanceVisible = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final router = GoRouter.of(context);

        if (router.canPop()) {
          router.pop();
        } else {
          if (context.mounted) {
            context.go("/home");
          }
        }
      },
      child: Scaffold(
        appBar: MyAppbar(
          userName: "Aung Aung",
          phoneNumber: "097856343342",
          userImageUrl:
              "https://images.unsplash.com/photo-1740252117044-2af197eea287?q=80&w=1160&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          actions: [
            IconButton(
              onPressed: () => context.push("/transactions"),
              icon: Icon(
                PhosphorIconsRegular.clockCounterClockwise,
                size: 24,
                color: AppColors.primary,
              ),
            ),
            SizedBox(width: 12),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildBalanceCard(textTheme),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _buildActionButton(
                      PhosphorIconsRegular.handCoins,
                      "cash_in".tr(),
                      textTheme,
                      onTap: () => context.push("/cash-in"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildActionButton(
                      PhosphorIconsRegular.handCoins,
                      "cash_out".tr(),
                      textTheme,
                      isFlipped: true,
                      onTap: () => context.push("/cash-out"),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _buildMenuItem(
                PhosphorIconsRegular.video,
                "cash_in_vid".tr(),
              ),
              _buildMenuItem(
                PhosphorIconsRegular.video,
                "cash_out_vid".tr(),
              ),
              _buildMenuItem(
                PhosphorIconsRegular.user,
                "create_acc_vid".tr(),
              ),
              _buildMenuItem(
                PhosphorIconsRegular.deviceMobile,
                "app_user_guide_vid".tr(),
              ),
              _buildMenuItem(
                PhosphorIconsRegular.gameController,
                "place_bet_vid".tr(),
              ),
              _buildMenuItem(
                PhosphorIconsRegular.telegramLogo,
                "contact_telegram".tr(),
              ),
              _buildMenuItem(
                PhosphorIconsRegular.chatsCircle,
                "contact_viber".tr(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBalanceCard(TextTheme textTheme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "balance".tr(),
                style: textTheme.bodySmall?.copyWith(color: Colors.white),
              ),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: () =>
                    setState(() => _isBalanceVisible = !_isBalanceVisible),
                icon: Icon(
                  _isBalanceVisible
                      ? PhosphorIconsRegular.eye
                      : PhosphorIconsRegular.eyeSlash,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                _isBalanceVisible ? "0" : "••••••",
                style: textTheme.bodyLarge?.copyWith(color: Colors.white),
              ),
              SizedBox(width: 8),
              Text(
                "kyat".tr(),
                style: textTheme.bodySmall?.copyWith(color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    IconData icon,
    String label,
    TextTheme textTheme, {
    bool isFlipped = false,
    VoidCallback? onTap,
  }) {
    Widget iconWidget = Icon(
      icon,
      color: Colors.black.withValues(alpha: .8),
      size: 28,
    );
    if (isFlipped) {
      iconWidget = Transform.flip(flipX: true, child: iconWidget);
    }

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.primary.withValues(alpha: .2)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              iconWidget,
              const SizedBox(height: 8),
              Text(
                label,
                style: textTheme.bodyMedium?.copyWith(color: Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String label, {bool isFlipped = false}) {
    final appTheme = Theme.of(context).textTheme;

    // Icon ကို လိုအပ်ရင် flip လုပ်ရန်
    Widget iconWidget = Icon(icon, color: AppColors.primary);
    if (isFlipped) {
      iconWidget = Transform.flip(flipX: true, child: iconWidget);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.primary.withValues(alpha: .2)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: iconWidget,
        title: Text(label, style: appTheme.bodySmall),
        onTap: () {},
      ),
    );
  }
}
