import 'package:base_2d3d_kit/presentations/screens/auth/login_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/auth/register_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/threedScreens/threed_bet_list_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/threedScreens/threed_bet_update.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/threedScreens/threed_betting_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/threedScreens/threed_select_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/threedScreens/threed_success_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/twodScreens/twod_bet_update.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/twodScreens/twod_betting_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/twodScreens/twod_quick_select_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/betting/twodScreens/twod_success_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/calendar/calendar_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/general/web_view_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/history/history_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/history/history_detail.dart';
import 'package:base_2d3d_kit/presentations/screens/onboarding/splash_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/profile/notifications_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/profile/profile_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/profile/profile_update_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/cash_in_confirm_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/cash_in_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/cash_out_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/transactions_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/wallet_screen.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/main_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../presentations/screens/betting/twodScreens/twod_select_screen.dart';
import '../../presentations/screens/home/home_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final rootNavigatorKey = GlobalKey<NavigatorState>();

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/transactions',
        builder: (context, state) => const TransactionsScreen(),
      ),
      GoRoute(
        path: '/profile-update',
        builder: (context, state) => const ProfileUpdateScreen(),
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/history-detail',
        builder: (context, state) {
          final orderData = state.extra;
          return HistoryDetail(order: orderData);
        },
      ),
      GoRoute(
        path: '/cash-in',
        builder: (context, state) => const CashInScreen(),
      ),
      GoRoute(
        path: '/cash-in-confirm',
        builder: (context, state) => const CashInConfirmScreen(),
      ),
      GoRoute(
        path: '/cash-out',
        builder: (context, state) => const CashOutScreen(),
      ),
      GoRoute(
        path: '/play-2d',
        builder: (context, state) => const TwodBettingScreen(),
      ),
      GoRoute(
        path: '/2d-bet-select-list',
        builder: (context, state) => const TwodSelectScreen(),
      ),
      GoRoute(
        path: '/2d-quick-select',
        builder: (context, state) => const TwodQuickSelectScreen(),
      ),
      GoRoute(
        path: '/2d-bet-list-edit',
        builder: (context, state) => const TwodBetUpdate(),
      ),
      GoRoute(
        path: '/2d-success',
        builder: (context, state) => const TwodSuccessScreen(),
      ),
      GoRoute(
        path: '/play-3d',
        builder: (context, state) => const ThreedBettingScreen(),
      ),
      GoRoute(
        path: '/3d-bet-list',
        builder: (context, state) => const ThreedBetListScreen(),
      ),
      GoRoute(
        path: '/3d-bet-select-list',
        builder: (context, state) => const ThreedSelectScreen(),
      ),
      GoRoute(
        path: '/3d-bet-list-edit',
        builder: (context, state) => const ThreedBetUpdate(),
      ),
      GoRoute(
        path: '/3d-success',
        builder: (context, state) => const ThreedSuccessScreen(),
      ),
      GoRoute(
        path: '/webview',
        builder: (context, state) {
          final url = state.uri.queryParameters['url'] ?? '';
          return WebViewScreen(url: url);
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainLayout(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/wallet',
                builder: (context, state) => const WalletScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/calendar',
                builder: (context, state) => const CalendarScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/history',
                builder: (context, state) => const HistoryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
