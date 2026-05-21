import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/screens/calendar/widgets/calendar_2d_view.dart';
import 'package:base_2d3d_kit/presentations/screens/calendar/widgets/calendar_3d_view.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/no_internet_banner.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final router = GoRouter.of(context);
        if (router.canPop()) {
          router.pop();
        } else {
          if (context.mounted) context.go("/home");
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: MyAppbar(title: "calendar".tr()),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
                child: NoInternetBanner(),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        text: "2D",
                        variant: _selectedIndex == 0
                            ? AppButtonVariant.filled
                            : AppButtonVariant.outlined,
                        onPressed: () => setState(() => _selectedIndex = 0),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppButton(
                        text: "3D",
                        variant: _selectedIndex == 1
                            ? AppButtonVariant.filled
                            : AppButtonVariant.outlined,
                        onPressed: () => setState(() => _selectedIndex = 1),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _selectedIndex == 0
                  ? const Calendar2DView()
                  : const Calendar3DView(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
