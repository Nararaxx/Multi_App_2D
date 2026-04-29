import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:billion_mobile/presentations/screens/course/widgets/course_list_item.dart';
import 'package:billion_mobile/presentations/widgets/layout/my_appbar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  final List<Map<String, dynamic>> courses = const [
    {
      "title": "Japanese for Beginners: The Foundation (N5)",
      "description":
          "Start your journey with Hiragana, Katakana, and basic kanji. Master essential greetings and the core SOV sentence structure for daily life.",
      "image":
          "https://images.unsplash.com/photo-1589395937658-0557e7d89fad?q=80&w=1412&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "category_name": "Foundational Japanese",
      "total_videos_count": 55,
      "teacher_name": "Sato Hiroshi",
    },
    {
      "title": "Intermediate Japanese: The Bridge to Fluency (N3)",
      "description":
          "Bridge the gap between basic and advanced. This course focuses on natural conversation flow, complex grammar patterns, and reading short essays.",
      "image":
          "https://images.unsplash.com/photo-1589395937658-0557e7d89fad?q=80&w=1412&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "category_name": "Intermediate Japanese",
      "total_videos_count": 72,
      "teacher_name": "Tanaka Yuki",
    },
    {
      "title": "Mastering Business Japanese & Keigo",
      "description":
          "Navigate the professional world in Japan. Learn essential honorifics (Keigo), email etiquette, and how to conduct yourself in formal meetings.",
      "image":
          "https://images.unsplash.com/photo-1589395937658-0557e7d89fad?q=80&w=1412&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "category_name": "Professional Japanese",
      "total_videos_count": 48,
      "teacher_name": "Yamamoto Kenji",
    },
    {
      "title": "Advanced Kanji Mastery (N2-N1)",
      "description":
          "Dive into the world of 2,000+ kanji. Explore radicals, compound words (Jukugo), and reading strategies for newspapers and academic journals.",
      "image":
          "https://images.unsplash.com/photo-1589395937658-0557e7d89fad?q=80&w=1412&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "category_name": "Kanji & Literacy",
      "total_videos_count": 90,
      "teacher_name": "Ito Minami",
    },
    {
      "title": "Japanese Culture & Real-World Listening",
      "description":
          "Improve your listening through immersion. Analyze dialects, pop culture references, and listen to native speakers in various social contexts.",
      "image":
          "https://images.unsplash.com/photo-1589395937658-0557e7d89fad?q=80&w=1412&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "category_name": "Conversation & Culture",
      "total_videos_count": 35,
      "teacher_name": "Chef Sarah Jenkins",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final router = GoRouter.of(context);

        if (router.canPop()) {
          router.pop();
        } else {
          if (context.mounted) {
            context.go("/home");
          }
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: MyAppbar(
          userName: "Min Khant",
          userImageUrl:
              "https://images.unsplash.com/photo-1654110455429-cf322b40a906?q=80&w=880&auto=format&fit=crop",
          onBackPress: () => context.go("/home"),
          showSearch: true,
        ),
        body: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 48),
          itemCount: courses.length,
          itemBuilder: (context, index) {
            final course = courses[index];
            return CourseListItem(
              course: courses[index],
              onTap: () => context.push("/courses/${course["id"]}"),
            );
          },
        ),
      ),
    );
  }
}
