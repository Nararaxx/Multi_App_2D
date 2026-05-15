import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/screens/auth/unauthenticate_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/profile/widgets/language_selector.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/config_item.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_switch.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/confirm_dialog.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/no_internet_banner.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/app_config_provider.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool _isEnableNoti = true;

  void handleLogout() {
    showDialog(
      context: context,
      builder: (context) => ConfirmDialog(
        title: "logout_confirm_title".tr(),
        message: "logout_confirm_description".tr(),
        confirmText: "con_btn".tr(),
        cancelText: "can_btn".tr(),
        confirmColor: AppColors.error,
        onConfirm: () {
          ref.read(authProvider.notifier).logout();
          if (context.mounted) {
            context.go('/login');
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final locale = context.locale;
    final textTheme = Theme.of(context).textTheme;

    if (authState.value?.status != AuthStatus.authenticated) {
      return const UnauthenticatedScreen(
        title: "auth_req_profile_page",
        message: "auth_req_profile_page_des",
      );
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
        backgroundColor: AppColors.background,
        appBar: MyAppbar(
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: SizedBox(
                height: 35,
                width: locale.languageCode == "en" ? 100 : 140,
                child: AppButton(
                  text: "update".tr(),
                  onPressed: () => context.push("/profile-update"),
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4, right: 4, bottom: 12),
                  child: NoInternetBanner(),
                ),
                // Statistics Section
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(
                      color: AppColors.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 8.0,
                            top: 2,
                            bottom: 3,
                          ),
                          child: Text(
                            "Statistics",
                            style: textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          childAspectRatio: 2,
                          crossAxisSpacing: 6,
                          mainAxisSpacing: 6,
                          children: [
                            _buildStatCard(
                              "Balance",
                              "0 MMK",
                              PhosphorIcons.wallet(),
                              textTheme,
                            ),
                            _buildStatCard(
                              "Balance",
                              "0 MMK",
                              PhosphorIcons.currencyCircleDollar(),
                              textTheme,
                            ),
                            _buildStatCard(
                              "2D Total Bet",
                              "0 MMK",
                              PhosphorIcons.gridNine(),
                              textTheme,
                            ),
                            _buildStatCard(
                              "2D Total Win",
                              "0 MMK",
                              PhosphorIcons.trophy(),
                              textTheme,
                            ),
                            _buildStatCard(
                              "3D Total Bet",
                              "0 MMK",
                              PhosphorIcons.cube(),
                              textTheme,
                            ),
                            _buildStatCard(
                              "3D Total Win",
                              "0 MMK",
                              PhosphorIcons.trophy(),
                              textTheme,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Invite Code
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text(
                    "invitation_code".tr(),
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Text(
                        "fdnvklsm",
                        style: textTheme.bodyMedium?.copyWith(
                          fontFamily: GoogleFonts.poppins().fontFamily,
                        ),
                      ),
                      const Spacer(),
                      Icon(PhosphorIcons.copy(), size: 20),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Settings
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text(
                    "settings".tr(),
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _buildSettingsList(context, textTheme),

                const SizedBox(height: 32),

                AppButton(
                  variant: AppButtonVariant.outlined,
                  width: double.infinity,
                  text: "logout".tr(),
                  startIcon: PhosphorIcons.signOut(),
                  onPressed: handleLogout,
                  borderColor: AppColors.primary.withValues(alpha: 0.2),
                  foregroundColor: AppColors.error,
                  borderRadius: 8,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    PhosphorIconData icon,
    TextTheme textTheme,
  ) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: ListTile(
        title: Row(
          children: [
            Icon(icon, size: 18, color: Colors.black.withValues(alpha: .5)),
            const SizedBox(width: 4),
            Text(
              title,
              style: textTheme.labelSmall?.copyWith(
                fontFamily: GoogleFonts.poppins().fontFamily,
                color: Colors.black.withValues(alpha: .5),
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(
            value,
            style: textTheme.bodyMedium?.copyWith(
              fontFamily: GoogleFonts.poppins().fontFamily,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsList(BuildContext context, TextTheme textTheme) {
    final configAsync = ref.watch(configProvider);

    // AsyncValue ထဲက အမှန်တကယ် ရှိနေတဲ့ ConfigState data ကို ဆွဲထုတ်ပါတယ်
    final configState = configAsync.value;
    final config = configState?.config;
    return Column(
      children: [
        _buildSettingsTile(
          context,
          textTheme,
          PhosphorIcons.globe(),
          "language".tr(),
          trailing: Icon(PhosphorIcons.caretRight(), size: 20),
          isExpanded: true,
          expandedChild: const LanguageSelector(),
        ),
        _buildSettingsTile(
          context,
          textTheme,
          _isEnableNoti
              ? PhosphorIcons.bellSimpleSlash()
              : PhosphorIcons.bellSimple(),
          _isEnableNoti ? "disable_noti".tr() : "enable_noti".tr(),
          trailing: AppSwitch(
            value: _isEnableNoti,
            onChanged: (val) => setState(() => _isEnableNoti = val),
          ),
        ),
        _buildSettingsTile(
          context,
          textTheme,
          PhosphorIcons.bell(),
          "notis".tr(),
          trailing: Icon(PhosphorIcons.caretRight(), size: 20),
          onTap: () => context.push("/notifications"),
        ),
        SizedBox(height: 4,),
        ConfigItem(
          icon: PhosphorIcons.shieldCheck(),
          label: "privacy".tr(),
          type: ConfigItemType.webView,
          value: config?.privacyPolicy,
        ),
        SizedBox(height: 8,),

        ConfigItem(
          icon: PhosphorIcons.fileText(),
          label: "terms".tr(),
          type: ConfigItemType.webView,
          value: config?.termsAndCondition,
        ),
      ],
    );
  }

  Widget _buildSettingsTile(
    BuildContext context,
    TextTheme textTheme,
    IconData icon,
    String title, {
    required Widget trailing,
    VoidCallback? onTap,
    bool isExpanded = false,
    Widget? expandedChild,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
        ),
        child: isExpanded
            ? Theme(
                data: Theme.of(context).copyWith(
                  dividerColor: Colors.transparent,
                  splashColor: Colors.transparent,
                ),
                child: ExpansionTile(
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(icon, color: AppColors.primary, size: 18),
                      SizedBox(width: 6),
                      Text(title, style: textTheme.bodyMedium),
                    ],
                  ),
                  children: [expandedChild!],
                ),
              )
            : Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 15,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(icon, color: AppColors.primary, size: 18),
                        const SizedBox(width: 8),
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(title, style: textTheme.bodyMedium),
                        ),
                      ],
                    ),
                    trailing,
                  ],
                ),
              ),
      ),
    );
  }
}
