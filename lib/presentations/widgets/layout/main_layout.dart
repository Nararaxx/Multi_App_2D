import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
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
            child: FadeTransition(
              opacity: _hideBarAnimation,
              child: _buildModernNav(context, theme),
            ),
          );
        },
      ),
    );
  }

  Widget _buildModernNav(BuildContext context, ThemeData theme) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: theme.colorScheme.surface.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(35),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(35),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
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
                        ? PhosphorIcons.squaresFour(PhosphorIconsStyle.fill)
                        : PhosphorIcons.squaresFour(),
                    'Courses',
                  ),
                  _navItem(
                    context,
                    2,
                    widget.navigationShell.currentIndex == 2
                        ? PhosphorIcons.heart(PhosphorIconsStyle.fill)
                        : PhosphorIcons.heart(),
                    'Favourites',
                  ),
                  _navItem(
                    context,
                    3,
                    widget.navigationShell.currentIndex == 3
                        ? PhosphorIcons.gearSix(PhosphorIconsStyle.fill)
                        : PhosphorIcons.gearSix(),
                    'Settings',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(
    BuildContext context,
    int index,
    IconData icon,
    String label,
  ) {
    final theme = Theme.of(context);
    final isSelected = widget.navigationShell.currentIndex == index;
    final activeColor = theme.colorScheme.primary;
    final inactiveColor = theme.colorScheme.onSurfaceVariant.withValues(
      alpha: 0.8,
    );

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
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 3,
              width: isSelected ? 20 : 0,
              decoration: BoxDecoration(
                color: activeColor,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 5),
            PhosphorIcon(
              icon,
              color: isSelected ? activeColor : inactiveColor,
              size: 20,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: isSelected ? activeColor : inactiveColor,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
