import 'package:billion_mobile/features/auth/login_screen.dart';
import 'package:billion_mobile/features/course/course_detail_screen.dart';
import 'package:billion_mobile/features/onboarding/onboarding_screen.dart';
import 'package:billion_mobile/features/onboarding/splash_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/home_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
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
    ],
  );
});
