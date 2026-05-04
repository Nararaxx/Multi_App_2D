import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/app_glass_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/brand_logo_circle.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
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
  Size get preferredSize => const Size.fromHeight(70);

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
      actions: actions ?? _buildDefaultActions(context, isLoggedIn),
    );
  }

  // --- User Info View (Home Page အတွက်) ---
  Widget _buildUserInfo(ThemeData theme) {
    final maskedPhone = phoneNumber != null && phoneNumber!.length > 3
        ? "********${phoneNumber!.substring(phoneNumber!.length - 3)}"
        : "**********";

    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundImage: userImageUrl != null
              ? NetworkImage(userImageUrl!)
              : null,
          child: userImageUrl == null
              ? Icon(PhosphorIcons.user(), size: 20)
              : null,
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              userName!,
              style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              maskedPhone,
              style: theme.textTheme.labelSmall?.copyWith(color: Colors.grey),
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
          AppGlassButton(
            child: IconButton(
              icon: Icon(
                PhosphorIcons.arrowLeft(),
                size: 20,
                color: Colors.black,
              ),
              onPressed: onBackPress ?? () => context.pop(),
            ),
          ),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: Text(
            title!,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  List<Widget> _buildDefaultActions(BuildContext context, bool isLoggedIn) {
    return [
      if (!isLoggedIn)
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: SizedBox(
            height: 35,
            width: 120, 
            child: AppButton(
              text: "ဝင်ရောက်ရန်",
              onPressed: () => context.push("/login"),
            ),
          ),
        ),
    ];
  }
}
