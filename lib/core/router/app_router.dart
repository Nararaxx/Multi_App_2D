import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/presentation/pages/home_screen.dart';

// create as a router provider Router to use the app globally
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      /*
      GoRoute(
        path: '/course-detail/:id',
        name: 'course-detail',
        builder: (context, state) {
          final courseId = state.pathParameters['id'];
          return CourseDetailScreen(id: courseId);
        },
      ),
      */
    ],
    // error handling screen
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Page not found: ${state.error}')),
    ),
  );
});