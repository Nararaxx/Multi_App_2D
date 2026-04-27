import 'package:billion_mobile/presentations/screens/home/widgets/category_widget.dart';
import 'package:flutter/material.dart';
import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:go_router/go_router.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final appTextTheme = Theme.of(context).textTheme;

    final categories = [
      'All Courses',
      'JLPT N5',
      'JLPT N4',
      'JLPT N3',
      'JLPT N2',
      'Speaking',
      'Listening',
      'Kanji Special',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Popular Categories",
                style: appTextTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () => context.push("/course-categories"),
                child: Text(
                  "See All",
                  style: appTextTheme.labelSmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: categories.map((label) {
              return CategoryWidget(label: label);
            }).toList(),
          ),
        ),
      ],
    );
  }
}
