import 'package:billion_mobile/features/auth/login_screen.dart';
import 'package:billion_mobile/features/course/course_detail_screen.dart';
import 'package:billion_mobile/features/course/courses_screen.dart';
import 'package:billion_mobile/features/course/favorite_courses_screen.dart';
import 'package:billion_mobile/features/onboarding/onboarding_screen.dart';
import 'package:billion_mobile/features/onboarding/splash_screen.dart';
import 'package:billion_mobile/features/settings/setting_screen.dart';
import 'package:billion_mobile/widgets/intro_check_screen.dart';
import 'package:billion_mobile/widgets/layout/main_layout.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/home_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: '/check-status',
        builder: (context, state) => const IntroCheckScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/course-detail',
        builder: (context, state) => const CourseDetailScreen(),
        redirect: (context, state) {
          final isLoggedIn = false;
          if (!isLoggedIn) '/login';
          return;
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
                path: '/courses',
                builder: (context, state) => const CoursesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/favourites',
                builder: (context, state) => const FavoriteCoursesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
