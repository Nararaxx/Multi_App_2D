import 'dart:ui';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class MainLayout extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const MainLayout({required this.navigationShell, super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout>
    with SingleTickerProviderStateMixin {
  late AnimationController _hideBarAnimation;
  bool _isVisible = true;

  @override
  void initState() {
    super.initState();
    _hideBarAnimation = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    )..value = 1.0;
  }

  @override
  void dispose() {
    _hideBarAnimation.dispose();
    super.dispose();
  }

  bool _handleScrollNotification(ScrollNotification notification) {
    if (notification is UserScrollNotification) {
      if (notification.direction == ScrollDirection.reverse) {
        // အောက်ကို scroll ဆွဲလျှင် (Navbar ဖျောက်မည်)
        if (_isVisible) {
          setState(() => _isVisible = false);
          _hideBarAnimation.reverse();
        }
      } else if (notification.direction == ScrollDirection.forward) {
        // အပေါ်ကို scroll ဆွဲလျှင် (Navbar ပြန်ဖော်မည်)
        if (!_isVisible) {
          setState(() => _isVisible = true);
          _hideBarAnimation.forward();
        }
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      extendBody: true,
      body: NotificationListener<ScrollNotification>(
        onNotification: _handleScrollNotification,
        child: widget.navigationShell,
      ),
      bottomNavigationBar: AnimatedBuilder(
        animation: _hideBarAnimation,
        builder: (context, child) {
          return SizeTransition(
            sizeFactor: _hideBarAnimation,
            axisAlignment: -1.0,
            child: _buildBottomNavBar(context, theme),
          );
        },
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context, ThemeData theme) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.9),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(
            context,
            0,
            widget.navigationShell.currentIndex == 0
                ? PhosphorIcons.house(PhosphorIconsStyle.fill)
                : PhosphorIcons.house(),
            'Home',
          ),
          _navItem(
            context,
            1,
            widget.navigationShell.currentIndex == 1
                ? PhosphorIcons.wallet(PhosphorIconsStyle.fill)
                : PhosphorIcons.wallet(),
            'Wallet',
          ),
          _navItem(
            context,
            2,
            widget.navigationShell.currentIndex == 2
                ? PhosphorIcons.calendarBlank(PhosphorIconsStyle.fill)
                : PhosphorIcons.calendarBlank(),
            'Calendar',
          ),
          _navItem(
            context,
            3,
            widget.navigationShell.currentIndex == 3
                ? PhosphorIcons.clockCounterClockwise(PhosphorIconsStyle.fill)
                : PhosphorIcons.clockCounterClockwise(),
            'History',
          ),
          _navItem(
            context,
            4,
            widget.navigationShell.currentIndex == 4
                ? PhosphorIcons.user(PhosphorIconsStyle.fill)
                : PhosphorIcons.user(),
            'Profile',
          ),
        ],
      ),
    );
  }

  Widget _navItem(
    BuildContext context,
    int index,
    IconData icon,
    String label,
  ) {
    final isSelected = widget.navigationShell.currentIndex == index;

    final activeColor = AppColors.primary;
    final inactiveColor = const Color(0xFF6B7280);

    return Expanded(
      child: InkWell(
        onTap: () => widget.navigationShell.goBranch(
          index,
          initialLocation: index == widget.navigationShell.currentIndex,
        ),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PhosphorIcon(
              icon,
              color: isSelected ? activeColor : inactiveColor,
              size: 20,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontFamily: GoogleFonts.poppins().fontFamily,
                color: isSelected ? activeColor : inactiveColor,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
