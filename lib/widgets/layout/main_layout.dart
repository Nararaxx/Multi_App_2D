import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class MainLayout extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainLayout({required this.navigationShell, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      // body အောက်ထိ background ရောက်စေချင်ရင် extendBody: true သုံးပါ
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: _buildModernNav(context, theme),
    );
  }

  Widget _buildModernNav(BuildContext context, ThemeData theme) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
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
              color: theme.dividerColor.withValues(alpha: 0.1),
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
                    navigationShell.currentIndex == 0
                        ? PhosphorIcons.house(PhosphorIconsStyle.fill)
                        : PhosphorIcons.house(),
                    'Home',
                  ),
                  _navItem(
                    context,
                    1,
                    navigationShell.currentIndex == 1
                        ? PhosphorIcons.squaresFour(PhosphorIconsStyle.fill)
                        : PhosphorIcons.squaresFour(),
                    'Courses',
                  ),
                  _navItem(
                    context,
                    2,
                    navigationShell.currentIndex == 2
                        ? PhosphorIcons.heart(PhosphorIconsStyle.fill)
                        : PhosphorIcons.heart(),
                    'Favourites',
                  ),
                  _navItem(
                    context,
                    3,
                    navigationShell.currentIndex == 3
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
    // IconData အနေနဲ့ပဲ လက်ခံပါမယ်
    IconData icon,
    String label,
  ) {
    final theme = Theme.of(context);
    final isSelected = navigationShell.currentIndex == index;

    final activeColor = theme.colorScheme.primary;
    final inactiveColor = theme.colorScheme.onSurfaceVariant.withValues(
      alpha: 0.6,
    );

    return Expanded(
      child: InkWell(
        onTap: () => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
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

            // အခုလို ပြောင်းသုံးပါ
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
                fontSize: 10
              ),
            ),
          ],
        ),
      ),
    );
  }
}
