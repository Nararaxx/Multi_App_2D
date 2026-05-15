import 'package:base_2d3d_kit/presentations/widgets/common/confirm_dialog.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/no_internet_banner.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';

class WalletScreen extends ConsumerStatefulWidget {
  const WalletScreen({super.key});

  @override
  ConsumerState<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends ConsumerState<WalletScreen> {
  bool _isBalanceVisible = false;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final textTheme = Theme.of(context).textTheme;

    final isAuthenticated = authState.value?.status == AuthStatus.authenticated;

    void handleCashTap(String href) {
      if (!isAuthenticated) {
        showDialog(
          context: context,
          builder: (context) => ConfirmDialog(
            title: "req_login_to_make_transaction_title".tr(),
            message: "req_login_to_make_transaction_des".tr(),
            confirmText: "con_btn".tr(),
            cancelText: "can_btn".tr(),
            confirmColor: AppColors.primary,
            onConfirm: () {
              context.go('/login');
            },
          ),
        );
        return;
      }
      context.push(href);
    }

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
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: NoInternetBanner(),
              ),
              _buildBalanceCard(
                textTheme,
                authState.value?.user?.balance.toString() ?? "0",
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _buildActionButton(
                      PhosphorIconsRegular.handCoins,
                      "cash_in".tr(),
                      textTheme,
                      onTap: () => handleCashTap("/cash-in"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildActionButton(
                      PhosphorIconsRegular.handCoins,
                      "cash_out".tr(),
                      textTheme,
                      isFlipped: true,
                      onTap: () => handleCashTap("/cash-out"),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _buildMenuItem(PhosphorIconsRegular.video, "cash_in_vid".tr()),
              _buildMenuItem(PhosphorIconsRegular.video, "cash_out_vid".tr()),
              _buildMenuItem(PhosphorIconsRegular.user, "create_acc_vid".tr()),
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

  Widget _buildBalanceCard(TextTheme textTheme, String balance) {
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
                _isBalanceVisible ? balance : "••••••",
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
