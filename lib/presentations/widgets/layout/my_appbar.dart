import 'dart:ui';
import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class MyAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final String? userName;
  final String? userImageUrl;
  final VoidCallback? onBackPress;
  final VoidCallback? onSearchPress;
  final bool? showSearch;

  const MyAppbar({
    super.key,
    this.title,
    this.userName,
    this.userImageUrl,
    this.onBackPress,
    this.onSearchPress,
    this.showSearch = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    final bool canPop = ModalRoute.of(context)?.canPop ?? false;
    final theme = Theme.of(context);
    final bool isLoggedIn = userName != null && userName!.isNotEmpty;

    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      centerTitle: false,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: title != null
            ? _buildTitleView(context, canPop, theme)
            : _buildUserHeader(isLoggedIn, theme),
      ),

      actions: [
        if (userName == null || userName!.isEmpty)
          _buildGlassButton(
            child: IconButton(
              icon: Icon(PhosphorIcons.signIn(), size: 20, color: Colors.black),
              onPressed: ()=> context.push("/login"),
            ),
          ),
        SizedBox(width: 12),
        if (showSearch == true)
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: _buildGlassButton(
              child: IconButton(
                onLongPress: onSearchPress ?? ()=> context.push("/search"),
                icon: Icon(
                  PhosphorIcons.magnifyingGlass(),
                  size: 20,
                  color: Colors.black,
                ),
                onPressed: onSearchPress,
              ),
            ),
          ),
      ],
    );
  }

  // --- Header Widgets ---

  // ၁။ Title ပါတဲ့ စာမျက်နှာတွေအတွက် View (e.g. Settings, Details)
  Widget _buildTitleView(BuildContext context, bool canPop, ThemeData theme) {
    return Row(
      children: [
        if (canPop || onBackPress != null)
          _buildGlassButton(
            child: IconButton(
              icon: Icon(
                PhosphorIcons.caretLeft(),
                size: 20,
                color: Colors.black,
              ),
              onPressed: onBackPress ?? () => Navigator.pop(context),
            ),
          ),
        if (canPop || onBackPress != null) const SizedBox(width: 12),
        Text(
          title!,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  // ၂။ Home Screen အတွက် User Info Header (Avatar + Name)
  Widget _buildUserHeader(bool isLoggedIn, ThemeData theme) {
    return Row(
      children: [
        _buildUserAvatar(),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Hi, ${isLoggedIn ? userName : "Guest"} 👋",
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text("Welcome Back!", style: theme.textTheme.labelSmall),
          ],
        ),
      ],
    );
  }

  // User Avatar အတွက် helper
  Widget _buildUserAvatar() {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.withAlpha(30)),
      ),
      child: ClipOval(
        child: (userImageUrl != null && userImageUrl!.isNotEmpty)
            ? Image.network(
                userImageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(PhosphorIcons.user(), color: Colors.black54),
              )
            : Container(
                color: Colors.grey.withAlpha(30),
                child: Icon(
                  PhosphorIcons.user(),
                  color: Colors.black54,
                  size: 20,
                ),
              ),
      ),
    );
  }

  // Glass style button helper
  Widget _buildGlassButton({required Widget child}) {
    return Center(
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.withAlpha(30),
              border: Border.all(color: Colors.white.withAlpha(50)),
            ),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
