import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_icon_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/brand_logo_circle.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class MyAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final String? userName;
  final String? phoneNumber;
  final String? userImageUrl;
  final VoidCallback? onBackPress;
  final List<Widget>? actions;

  const MyAppbar({
    super.key,
    this.title,
    this.userName,
    this.phoneNumber,
    this.userImageUrl,
    this.onBackPress,
    this.actions,
  });

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    final bool canPop = ModalRoute.of(context)?.canPop ?? false;
    final theme = Theme.of(context);
    final bool isLoggedIn = userName != null && userName!.isNotEmpty;
    final bool hasTitle = title != null && title!.isNotEmpty;

    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      centerTitle: false,
      automaticallyImplyLeading: false,
      titleSpacing: 16,
      title: hasTitle
          ? _buildTitleView(context, canPop, theme)
          : (isLoggedIn ? _buildUserInfo(theme) : BrandLogoCircle(size: 40)),
      actions: !hasTitle
          ? (actions ?? _buildDefaultActions(context, isLoggedIn))
          : null,
    );
  }

  // --- User Info View (Home Page အတွက်) ---
  Widget _buildUserInfo(ThemeData theme) {
    final maskedPhone = phoneNumber != null && phoneNumber!.length > 3
        ? "********${phoneNumber!.substring(phoneNumber!.length - 3)}"
        : "**********";

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(.5),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: .1),
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            backgroundColor: AppColors.cardBg,
            radius: 25,
            backgroundImage: userImageUrl != null
                ? NetworkImage(userImageUrl!)
                : null,
            child: userImageUrl == null
                ? Icon(PhosphorIcons.user(), size: 20)
                : null,
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              userName!,
              style: theme.textTheme.labelLarge?.copyWith(
                fontFamily: GoogleFonts.poppins().fontFamily,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text(
              maskedPhone,
              style: theme.textTheme.labelSmall?.copyWith(
                color: Colors.grey,
                fontFamily: GoogleFonts.poppins().fontFamily,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTitleView(BuildContext context, bool canPop, ThemeData theme) {
    return Row(
      children: [
        if (canPop || onBackPress != null) ...[
          AppIconButton(
            child: IconButton(
              icon: Icon(
                PhosphorIcons.arrowLeft(PhosphorIconsStyle.bold),
                size: 20,
                color: AppColors.primary,
              ),
              onPressed: onBackPress ?? () => context.pop(),
            ),
          ),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: Text(
            title!,
            style: theme.textTheme.headlineSmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  List<Widget> _buildDefaultActions(BuildContext context, bool isLoggedIn) {
    final locale = context.locale;
    return [
      if (!isLoggedIn)
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: SizedBox(
            height: 35,
            width: locale.languageCode == "en" ? 85 : 135,
            child: AppButton(
              text: "to_login".tr(),
              onPressed: () => context.go("/login"),
            ),
          ),
        ),
    ];
  }
}
