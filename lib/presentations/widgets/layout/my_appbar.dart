import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_icon_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/brand_logo_circle.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/render_image.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class MyAppbar extends ConsumerWidget implements PreferredSizeWidget {
  final String? title;
  final VoidCallback? onBackPress;
  final List<Widget>? actions;

  const MyAppbar({super.key, this.title, this.onBackPress, this.actions});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool canPop = ModalRoute.of(context)?.canPop ?? false;
    final theme = Theme.of(context);
    final bool hasTitle = title != null && title!.isNotEmpty;

    // Auth State ကို ဒီမှာ watch လုပ်မယ်
    final authState = ref.watch(authProvider);

    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      centerTitle: false,
      automaticallyImplyLeading: false,
      titleSpacing: 16,
      title: hasTitle
          ? _buildTitleView(context, canPop, theme)
          : _buildDynamicLeading(authState, theme, context),
      actions:
          actions ??
          _buildDefaultActions(context, authState.value?.user != null),
    );
  }

  Widget _buildDynamicLeading(
    AsyncValue authState,
    ThemeData theme,
    BuildContext context,
  ) {
    return authState.maybeWhen(
      data: (state) {
        final user = state.user;
        if (user != null) {
          return _buildUserInfo(
            context,
            theme,
            user.username ?? "",
            user.phoneNumber ?? "",
            "assets/images/default_avatar.png",
          );
        }
        return const BrandLogoCircle(size: 40);
      },
      orElse: () => const BrandLogoCircle(size: 40),
    );
  }

  Widget _buildUserInfo(
    BuildContext context,
    ThemeData theme,
    String name,
    String phone,
    String imageUrl,
  ) {
    final maskedPhone = phone.length > 3
        ? "********${phone.substring(phone.length - 3)}"
        : "**********";

    return GestureDetector(
      onTap: () => context.push("/profile-update"),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(.5),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: .1),
              shape: BoxShape.circle,
            ),
            child: RenderImage(
              imageUrl: imageUrl,
              width: 45,
              height: 45,
              borderRadius: 22.5,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                name,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontFamily: GoogleFonts.poppins().fontFamily,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                maskedPhone,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: Colors.black.withValues(alpha: .5),
                  fontFamily: GoogleFonts.poppins().fontFamily,
                ),
              ),
            ],
          ),
        ],
      ),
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
          child: Center(
            child: SizedBox(
              height: 35,
              width: locale.languageCode == "en" ? 85 : 135,
              child: AppButton(
                text: "to_login".tr(),
                onPressed: () => context.go("/login"),
              ),
            ),
          ),
        ),
    ];
  }
}
