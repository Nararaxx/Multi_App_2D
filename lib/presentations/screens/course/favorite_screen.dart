import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:billion_mobile/presentations/screens/course/widgets/course_list_item.dart';
import 'package:billion_mobile/presentations/widgets/empty_state_widget.dart';
import 'package:billion_mobile/presentations/widgets/layout/my_appbar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> favoriteCourses = [
      {
        "title": "N5 Basic Course",
        "description": "Start your Japanese journey from zero.",
        "teacher_name": "Aung Myo",
        "image":
            "https://images.unsplash.com/photo-1528459801416-a9e53bbf4e17?q=80&w=500&auto=format&fit=crop",
      },
      {
        "title": "N4 Intermediate",
        "description": "Master basic grammar and 300 Kanji.",
        "teacher_name": "Su Su",
        "image":
            "https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=500&auto=format&fit=crop",
      },
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final router = GoRouter.of(context);
        if (router.canPop()) {
          router.pop();
        } else {
          context.go("/home");
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: MyAppbar(
          title: "My Favorites",
          onBackPress: () => context.go("/home"),
          showSearch: false,
        ),
        body: favoriteCourses.isEmpty
            ? EmptyStateWidget(
                icon: PhosphorIcons.heartBreak(PhosphorIconsStyle.light),
                title: "No Favorites Yet",
                description:
                    "Explore our courses and save your favorites to see them here later!",
              )
            : _buildFavoriteList(favoriteCourses),
      ),
    );
  }

  // Favorites ရှိနေတဲ့အချိန်ပြမည့် List
  Widget _buildFavoriteList(List<Map<String, dynamic>> courses) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        return CourseListItem(
          course: courses[index],
          onTap: () {
          },
        );
      },
    );
  }
}
