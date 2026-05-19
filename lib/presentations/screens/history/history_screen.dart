import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/core/utils/datetime_utils.dart';
import 'package:base_2d3d_kit/presentations/screens/auth/unauthenticate_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/history/widgets/history_list_2d.dart';
import 'package:base_2d3d_kit/presentations/screens/history/widgets/history_list_3d.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/no_internet_banner.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final dateRange = DateTimeUtils.getCurrentMonthRange();
    final startDate = dateRange['fromDate'];
    final endDate = dateRange['toDate'];
    final authState = ref.watch(authProvider);
    final textTheme = Theme.of(context).textTheme;
    final locale = context.locale.languageCode;

    if (authState.value?.status != AuthStatus.authenticated) {
      return const UnauthenticatedScreen(
        title: "auth_req_bet_history_page",
        message: "auth_req_bet_history_page_des",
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
          if (context.mounted) context.go("/home");
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: MyAppbar(title: "place_bet_history".tr()),
        body: Column(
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
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.hightlight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "${locale == "en" ? "from".tr() : ""} $startDate ${locale == "en" ? "to".tr() : "from".tr()} $endDate ${locale == "my" ? "to".tr() : ""}",
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _selectedIndex == 0
                  ? const HistoryList2D()
                  : const HistoryList3D(),
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
