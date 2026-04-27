import 'package:billion_mobile/presentations/screens/home/widgets/home_carousel.dart';
import 'package:billion_mobile/presentations/screens/home/widgets/home_categories.dart';
import 'package:billion_mobile/presentations/screens/home/widgets/popular_courses_list.dart';
import 'package:billion_mobile/presentations/widgets/layout/my_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final List<String> imgList = [
      'https://images.unsplash.com/photo-1542051841857-5f90071e7989?q=80&w=1470&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1546410531-bb4caa6b424d?q=80&w=1471&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1517605817225-1a38c494d974?q=80&w=1470&auto=format&fit=crop',
    ];

    return Scaffold(
      appBar: const MyAppbar(
        userName: "",
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Carousel Section ---
            HomeCarousel(imgList: imgList),
            SizedBox(height: 12),
            // --- Categories Section ---
            HomeCategories(),
            SizedBox(height: 12),
            // popular courses list
            PopularCoursesList(),
            SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
