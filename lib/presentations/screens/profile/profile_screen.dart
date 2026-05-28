import 'package:base_2d3d_kit/core/storage/local_storage.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/screens/auth/unauthenticate_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/profile/widgets/copyable_container.dart';
import 'package:base_2d3d_kit/presentations/screens/profile/widgets/language_selector.dart';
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
  late bool _isEnableNoti;
  bool _isLanguageExpanded = false;

  @override
  void initState() {
    super.initState();
    _isEnableNoti = LocalStorage.isNotificationEnabled();
  }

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

  void _navigateToWebView(BuildContext context, String? rawUrl) {
    if (rawUrl == null || rawUrl.trim().isEmpty) return;

    String cleanUrl = rawUrl.trim();
    if (!cleanUrl.startsWith('http://') && !cleanUrl.startsWith('https://')) {
      cleanUrl = 'https://$cleanUrl';
    }

    context.push('/webview?url=${Uri.encodeComponent(cleanUrl)}');
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final user = authState.value?.user;
    // final locale = context.locale;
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
          // actions: [
          //   Padding(
          //     padding: const EdgeInsets.only(right: 12),
          //     child: SizedBox(
          //       height: 35,
          //       width: locale.languageCode == "en" ? 100 : 140,
          //       child: AppButton(
          //         text: "update".tr(),
          //         onPressed: () => context.push("/profile-update"),
          //       ),
          //     ),
          //   ),
          // ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NoInternetBanner(
                  margin: EdgeInsetsGeometry.fromLTRB(0, 0, 0, 12),
                ),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(
                      color: AppColors.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Invite Code
                        Text(
                          "invitation_code".tr(),
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),

                        CopyableContainer(
                          textToCopy: user?.invitationCode ?? "",
                          icon: Icon(PhosphorIcons.copy(), size: 20),
                          onCopied: () {},
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 4),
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
                            "statistics".tr(),
                            style: textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          childAspectRatio: 1.5,
                          crossAxisSpacing: 6,
                          mainAxisSpacing: 6,
                          children: [
                            _buildStatCard(
                              "balance".tr(),
                              "${user?.balance ?? "0"} ${"kyat".tr()}",
                              PhosphorIcons.wallet(),
                              textTheme,
                              AppColors.accent
                            ),
                            _buildStatCard(
                              "2d_win_rate".tr(),
                              "${user?.twoDWinRate.toString() ?? "0.0"} %",
                              PhosphorIcons.sealPercent(),
                              textTheme,
                              AppColors.hightlight
                            ),
                            _buildStatCard(
                              "2d_total_bet".tr(),
                              "${user?.totalTwoDBetAmount ?? "0"} ${"kyat".tr()}",
                              PhosphorIcons.gridNine(),
                              textTheme,
                              AppColors.error
                            ),
                            _buildStatCard(
                              "2d_total_win".tr(),
                              "${user?.totalTwoDRewardAmount ?? "0"} ${"kyat".tr()}",
                              PhosphorIcons.trophy(),
                              textTheme,
                              AppColors.success
                            ),
                            _buildStatCard(
                              "3d_total_bet".tr(),
                              "${user?.totalThreeDBetAmount ?? "0"} ${"kyat".tr()}",
                              PhosphorIcons.cube(),
                              textTheme,
                              AppColors.error
                            ),
                            _buildStatCard(
                              "3d_total_win".tr(),
                              "${user?.totalThreeDRewardAmount ?? "0"} ${"kyat".tr()}",
                              PhosphorIcons.trophy(),
                              textTheme,
                              AppColors.success
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Settings
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(
                      color: AppColors.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "settings".tr(),
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _buildSettingsList(context, textTheme),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: AppButton(
                    width: double.infinity,
                    text: "logout".tr(),
                    startIcon: PhosphorIcons.signOut(),
                    onPressed: handleLogout,
                    backgroundColor: AppColors.error,
                    borderRadius: 8,
                  ),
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
    Color iconColor,
  ) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: ListTile(
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: iconColor),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                title,
                style: textTheme.labelSmall?.copyWith(
                  fontFamily: GoogleFonts.poppins().fontFamily,
                  color: Colors.black.withValues(alpha: .5),
                ),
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
    final configState = configAsync.value;
    final config = configState?.config;

    return Column(
      children: [
        _buildSettingsTile(
          context,
          textTheme,
          PhosphorIcons.bell(),
          "notis".tr(),
          trailing: Icon(PhosphorIcons.caretRight(), size: 20),
          onTap: () => context.push("/notifications"),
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
            onChanged: (val) {
              LocalStorage.saveNotificationStatus(val);
              setState(() => _isEnableNoti = val);
            },
          ),
        ),
        _buildSettingsTile(
          context,
          textTheme,
          PhosphorIcons.globe(),
          "language".tr(),
          trailing: Icon(
            _isLanguageExpanded
                ? PhosphorIcons.caretDown()
                : PhosphorIcons.caretRight(),
            size: 20,
          ),
          onTap: () {
            setState(() {
              _isLanguageExpanded = !_isLanguageExpanded;
            });
          },
        ),
        if (_isLanguageExpanded)
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
            child: const LanguageSelector(),
          ),
        _buildSettingsTile(
          context,
          textTheme,
          PhosphorIcons.shieldCheck(),
          "privacy".tr(),
          trailing: Icon(PhosphorIcons.caretRight(), size: 20),
          onTap:
              config?.privacyPolicy != null &&
                  config!.privacyPolicy!.trim().isNotEmpty
              ? () => _navigateToWebView(context, config.privacyPolicy)
              : null,
        ),

        _buildSettingsTile(
          context,
          textTheme,
          PhosphorIcons.fileText(),
          "terms".tr(),
          trailing: Icon(PhosphorIcons.caretRight(), size: 20),
          onTap:
              config?.termsAndCondition != null &&
                  config!.termsAndCondition!.trim().isNotEmpty
              ? () => _navigateToWebView(context, config.termsAndCondition)
              : null,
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
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(icon, color: AppColors.primary, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: textTheme.bodyMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}
