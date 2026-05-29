import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/balance_card.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/cash_in_out_btn.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/config_item.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/confirm_dialog.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/no_internet_banner.dart';
import 'package:base_2d3d_kit/providers/app_config_provider.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:skeletonizer/skeletonizer.dart';

class WalletScreen extends ConsumerStatefulWidget {
  const WalletScreen({super.key});

  @override
  ConsumerState<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends ConsumerState<WalletScreen> {
  @override
  Widget build(BuildContext context) {
    final configStateAsync = ref.watch(configProvider);
    final authState = ref.watch(authProvider);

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
      child: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () async {
          await ref.read(authProvider.notifier).fetchAndSetProfile();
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
                NoInternetBanner(margin: EdgeInsetsGeometry.only(bottom: 12),),

                BalanceCard(
                  balance: authState.value?.user?.balance.toString() ?? "0",
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: CashInOutBtn(
                        imageUrl: "assets/images/cash_in_icon.svg",
                        label: "cash_in".tr(),
                        isFlipped: false,
                        onTap: () => handleCashTap("/cash-in"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CashInOutBtn(
                        imageUrl: "assets/images/cash_out_icon.svg",
                        label: "cash_out".tr(),
                        isFlipped: true,
                        onTap: () => handleCashTap("/cash-out"),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                configStateAsync.when(
                  data: (configState) {
                    final config = configState.config;
        
                    return Column(
                      children: [
                        ConfigItem(
                          imageUrl: "assets/images/cash_in_icon.svg",
                          // icon: PhosphorIconsRegular.video,
                          label: "cash_in_vid".tr(),
                          value: config?.cashInVideo,
                          type: ConfigItemType.webView,
                        ),
                        SizedBox(height: 12),
        
                        ConfigItem(
                          // icon: PhosphorIconsRegular.video,
                          imageUrl: "assets/images/cash_out_icon.svg",
                          label: "cash_out_vid".tr(),
                          value: config?.cashOutVideo,
                          type: ConfigItemType.webView,
                        ),
                        SizedBox(height: 12),
        
                        ConfigItem(
                          // icon: PhosphorIconsRegular.deviceMobile,
                          imageUrl: "assets/images/proicons_phone.svg",
                          label: "app_user_guide_vid".tr(),
                          value: config?.howToVideo,
                          type: ConfigItemType.webView,
                        ),
                        SizedBox(height: 12),
        
                        ConfigItem(
                          icon: PhosphorIconsRegular.gameController,
                          iconColor: Color(0xffA736AC),
                          label: "place_bet_vid".tr(),
                          value: config?.howToPlay,
                          type: ConfigItemType.webView,
                        ),
                        SizedBox(height: 12),
        
                        ConfigItem(
                          imageUrl: "assets/images/telegram_icon.svg",
                          // icon: PhosphorIconsRegular.telegramLogo,
                          label: "contact_telegram".tr(),
                          value: config?.telegram,
                          type: ConfigItemType.telegram,
                        ),
                        SizedBox(height: 12),
        
                        ConfigItem(
                          imageUrl: "assets/images/viber_icon.svg",
                          // icon: PhosphorIconsRegular.chatsCircle,
                          label: "contact_viber".tr(),
                          value: config?.viber,
                          type: ConfigItemType.viber,
                        ),
                        SizedBox(height: 24),
                      ],
                    );
                  },
                  loading: () => Skeletonizer(
                    enabled: true,
                    child: Column(
                      children: [
                        ConfigItem(
                          icon: PhosphorIconsRegular.video,
                          label: "Loading Text Place Holder",
                          type: ConfigItemType.webView,
                        ),
                        SizedBox(height: 12),
        
                        ConfigItem(
                          icon: PhosphorIconsRegular.video,
                          label: "Loading Text Place Holder",
                          type: ConfigItemType.webView,
                        ),
                        SizedBox(height: 12),
        
                        ConfigItem(
                          icon: PhosphorIconsRegular.deviceMobile,
                          label: "Loading Text Place Holder",
                          type: ConfigItemType.webView,
                        ),
                        SizedBox(height: 12),
        
                        ConfigItem(
                          icon: PhosphorIconsRegular.gameController,
                          label: "Loading Text Place Holder",
                          type: ConfigItemType.webView,
                        ),
                        SizedBox(height: 12),
        
                        ConfigItem(
                          icon: PhosphorIconsRegular.telegramLogo,
                          label: "Loading Text Place Holder",
                          type: ConfigItemType.webView,
                        ),
                        SizedBox(height: 12),
        
                        ConfigItem(
                          icon: PhosphorIconsRegular.chatsCircle,
                          label: "Loading Text Place Holder",
                          type: ConfigItemType.webView,
                        ),
                        SizedBox(height: 24),
                      ],
                    ),
                  ),
                  error: (error, stackTrace) => Column(
                    children: [
                      ConfigItem(
                        icon: PhosphorIconsRegular.video,
                        label: "cash_in_vid".tr(),
                        type: ConfigItemType.webView,
                      ),
                      SizedBox(height: 12),
        
                      ConfigItem(
                        icon: PhosphorIconsRegular.video,
                        label: "cash_out_vid".tr(),
                        type: ConfigItemType.webView,
                      ),
                      SizedBox(height: 12),
        
                      ConfigItem(
                        icon: PhosphorIconsRegular.user,
                        label: "create_acc_vid".tr(),
                        type: ConfigItemType.webView,
                      ),
                      SizedBox(height: 12),
        
                      ConfigItem(
                        icon: PhosphorIconsRegular.deviceMobile,
                        label: "app_user_guide_vid".tr(),
                        type: ConfigItemType.webView,
                      ),
                      SizedBox(height: 12),
        
                      ConfigItem(
                        icon: PhosphorIconsRegular.gameController,
                        label: "place_bet_vid".tr(),
                        type: ConfigItemType.webView,
                      ),
                      SizedBox(height: 12),
        
                      ConfigItem(
                        icon: PhosphorIconsRegular.telegramLogo,
                        label: "contact_telegram".tr(),
                        type: ConfigItemType.telegram,
                      ),
                      SizedBox(height: 12),
        
                      ConfigItem(
                        icon: PhosphorIconsRegular.chatsCircle,
                        label: "contact_viber".tr(),
                        type: ConfigItemType.viber,
                      ),
                      SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
