import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:billion_mobile/models/course_category_model.dart';
import 'package:billion_mobile/presentations/screens/home/widgets/category_widget.dart';
import 'package:flutter/material.dart';
import 'package:billion_mobile/presentations/widgets/layout/my_appbar.dart';

class CourseCategoriesScreen extends StatelessWidget {
  const CourseCategoriesScreen({super.key});

  final List<CourseCategory> categories = const [
    CourseCategory(id: '1', name: 'Development'),
    CourseCategory(id: '2', name: 'Business'),
    CourseCategory(id: '3', name: 'Design'),
    CourseCategory(id: '4', name: 'Marketing'),
    CourseCategory(id: '5', name: 'Finance'),
    CourseCategory(id: '6', name: 'Lifestyle'),
    CourseCategory(id: '7', name: 'Music'),
    CourseCategory(id: '8', name: 'Health'),
    CourseCategory(id: '9', name: 'Personal Development'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MyAppbar(title: "Categories"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Wrap(
          spacing: 2,
          runSpacing: 4,
          alignment: WrapAlignment.start,
          children: categories.map((category) {
            return CategoryWidget(label: category.name);
          }).toList(),
        ),
      ),
    );
  }
}
