import 'package:billion_mobile/presentations/screens/auth/login_screen.dart';
import 'package:billion_mobile/presentations/screens/certificate/certificates_list_screen.dart';
import 'package:billion_mobile/presentations/screens/course/course_categories_screen.dart';
import 'package:billion_mobile/presentations/screens/course/course_detail_screen.dart';
import 'package:billion_mobile/presentations/screens/course/courses_screen.dart';
import 'package:billion_mobile/presentations/screens/course/favorite_screen.dart';
import 'package:billion_mobile/presentations/screens/course/search_course_screen.dart';
import 'package:billion_mobile/presentations/screens/onboarding/onboarding_screen.dart';
import 'package:billion_mobile/presentations/screens/onboarding/splash_screen.dart';
import 'package:billion_mobile/presentations/screens/settings/account_setting_screen.dart';
import 'package:billion_mobile/presentations/screens/settings/setting_screen.dart';
import 'package:billion_mobile/presentations/widgets/intro_check_screen.dart';
import 'package:billion_mobile/presentations/widgets/layout/main_layout.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../presentations/screens/home/home_screen.dart';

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
        path: '/course-categories',
        builder: (context, state) => CourseCategoriesScreen(),
      ),
      GoRoute(
        path: '/courses/:id',
        builder: (context, state) {
          final courseId = state.pathParameters['id']!;
          return CourseDetailScreen(courseId: courseId);
        },
      ),
      GoRoute(
        path: '/account-setting',
        builder: (context, state) => const AccountSettingScreen(),
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) => const SearchCourseScreen(),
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
                builder: (context, state) => const FavoriteScreen(),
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
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/certificates',
                builder: (context, state) => const CertificatesListScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
