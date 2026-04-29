import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:billion_mobile/presentations/screens/course/lesson_screen.dart';
import 'package:billion_mobile/presentations/widgets/app_glass_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class CourseDetailScreen extends StatelessWidget {
  final String courseId;

  const CourseDetailScreen({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    // Dummy Lessons Data (တကယ့် App မှာ API သို့မဟုတ် Provider မှလာမည်)
    final List<Map<String, dynamic>> lessons = [
      {
        "title": "Introduction to Japanese Grammar",
        "duration": "12:45",
        "thumbnail":
            "https://images.unsplash.com/photo-1528459801416-a9e53bbf4e17?q=80&w=500&auto=format&fit=crop",
        "video_url": "https://youtu.be/yG0cu0Yk52Y?si=DmfDHeRt011XEJ9o",
      },
      {
        "title": "Hiragana Mastery: Part 1",
        "duration": "15:20",
        "thumbnail":
            "https://images.unsplash.com/photo-1528459801416-a9e53bbf4e17?q=80&w=500&auto=format&fit=crop",
        "video_url": "https://youtu.be/yG0cu0Yk52Y?si=DmfDHeRt011XEJ9o",
      },
      {
        "title": "Daily Greetings and Etiquette",
        "duration": "10:10",
        "thumbnail":
            "https://images.unsplash.com/photo-1528459801416-a9e53bbf4e17?q=80&w=500&auto=format&fit=crop",
        "video_url": "https://youtu.be/yG0cu0Yk52Y?si=DmfDHeRt011XEJ9o",
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // --- Custom App Bar with Course Image ---
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            leading: AppGlassButton(
              child: IconButton(
                icon: Icon(
                  PhosphorIcons.caretLeft(),
                  color: Colors.white,
                  size: 18,
                ),
                onPressed: () => context.pop(),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    "https://images.unsplash.com/photo-1589395937658-0557e7d89fad?q=80&w=1412&auto=format&fit=crop",
                    fit: BoxFit.cover,
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black45,
                          Colors.transparent,
                          Colors.black87,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // --- Course Info & Lesson List ---
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Japanese for Beginners (N5)",
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Master basic kanji, greetings, and sentence structures for daily conversation.",
                    style: textTheme.bodySmall?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Course Content",
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "${lessons.length} Lessons",
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // --- Lessons List View ---
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final lesson = lessons[index];
                return _buildLessonCard(context, lesson, index + 1, textTheme);
              }, childCount: lessons.length),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }

  Widget _buildLessonCard(
    BuildContext context,
    Map<String, dynamic> lesson,
    int index,
    TextTheme textTheme,
  ) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LessonScreen(
              videoUrl: lesson["video_url"],
              title: lesson["title"],
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    lesson["thumbnail"],
                    width: 100,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.8),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),

            // Lesson Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Lesson $index: ${lesson["title"]}",
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(PhosphorIcons.clock(), size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        lesson["duration"],
                        style: textTheme.labelSmall?.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
