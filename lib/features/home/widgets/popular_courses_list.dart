import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:billion_mobile/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class PopularCoursesList extends StatelessWidget {
  const PopularCoursesList({super.key});

  final List<Map<String, dynamic>> courses = const [
    {
      "title": "Japanese for Beginners: The Foundation (N5)",
      "description":
          "Start your journey with Hiragana, Katakana, and basic kanji. Master essential greetings and the core SOV sentence structure for daily life.",
      "image":
          "https://images.unsplash.com/photo-1528164344705-4754268799ce?q=80&w=1422&auto=format&fit=crop",
      "category_name": "Foundational Japanese",
      "total_videos_count": 55,
      "teacher_name": "Sato Hiroshi",
    },
    {
      "title": "Intermediate Japanese: The Bridge to Fluency (N3)",
      "description":
          "Bridge the gap between basic and advanced. This course focuses on natural conversation flow, complex grammar patterns, and reading short essays.",
      "image":
          "https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?q=80&w=1470&auto=format&fit=crop",
      "category_name": "Intermediate Japanese",
      "total_videos_count": 72,
      "teacher_name": "Tanaka Yuki",
    },
    {
      "title": "Mastering Business Japanese & Keigo",
      "description":
          "Navigate the professional world in Japan. Learn essential honorifics (Keigo), email etiquette, and how to conduct yourself in formal meetings.",
      "image":
          "https://images.unsplash.com/photo-1521737711867-e3b97375f902?q=80&w=1470&auto=format&fit=crop",
      "category_name": "Professional Japanese",
      "total_videos_count": 48,
      "teacher_name": "Yamamoto Kenji",
    },
    {
      "title": "Advanced Kanji Mastery (N2-N1)",
      "description":
          "Dive into the world of 2,000+ kanji. Explore radicals, compound words (Jukugo), and reading strategies for newspapers and academic journals.",
      "image":
          "https://images.unsplash.com/photo-1578632292335-df3abbb0d586?q=80&w=1470&auto=format&fit=crop",
      "category_name": "Kanji & Literacy",
      "total_videos_count": 90,
      "teacher_name": "Ito Minami",
    },
    {
      "title": "Japanese Culture & Real-World Listening",
      "description":
          "Improve your listening through immersion. Analyze dialects, pop culture references, and listen to native speakers in various social contexts.",
      "image":
          "https://images.unsplash.com/photo-1490730141103-6ca3d751c34e?q=80&w=1470&auto=format&fit=crop",
      "category_name": "Conversation & Culture",
      "total_videos_count": 35,
      "teacher_name": "Chef Sarah Jenkins",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final Color cardColor = index.isEven
            ? AppColors.primaryLight
            : Colors.white;

        return CourseCard(
          course: courses[index],
          index: index,
          bgColor: cardColor,
        );
      },
    );
  }
}

class CourseCard extends StatelessWidget {
  final Map<String, dynamic> course;
  final int index;
  final Color bgColor;

  const CourseCard({
    super.key,
    required this.course,
    required this.index,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    final appTextTheme = Theme.of(context).textTheme;
    final bool isNeon = bgColor == AppColors.primaryLight;
    final Color mainTextColor = Colors.black;
    final Color secondaryTextColor = isNeon
        ? Colors.black.withValues(alpha: 0.7)
        : Colors.black54;
    final Color iconBoxBorder = isNeon
        ? Colors.black.withValues(alpha: 0.2)
        : Colors.black.withValues(alpha: 0.1);

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          if (!isNeon)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: iconBoxBorder),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  PhosphorIcons.bookOpen(),
                  size: 22,
                  color: mainTextColor,
                ),
              ),
              Text(
                "COURSE ${index + 1}",
                style: appTextTheme.labelLarge?.copyWith(
                  color: mainTextColor,
                  letterSpacing: 1.5,
                ),
              ),
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.black,
                child: Icon(
                  PhosphorIcons.dotsThreeOutline(PhosphorIconsStyle.fill),
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            course['category_name'].toUpperCase(),
            style: appTextTheme.labelMedium?.copyWith(
              color: secondaryTextColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(course['title'], style: appTextTheme.headlineMedium),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course['teacher_name'],
                    style: appTextTheme.headlineSmall?.copyWith(
                      color: mainTextColor,
                    ),
                  ),
                  Text(
                    "Professional Teacher",
                    style: appTextTheme.labelMedium?.copyWith(
                      color: secondaryTextColor,
                    ),
                  ),
                ],
              ),
              _buildInfoBadge(
                "${course['total_videos_count']} Videos",
                color: mainTextColor,
                icon: PhosphorIcons.playCircle(),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 40,
            child: AppButton(
              width: double.infinity,
              borderRadius: 30,
              text: "Learn More",
              onPressed: () {},
              variant: isNeon
                  ? AppButtonVariant.filled
                  : AppButtonVariant.outlined,
              backgroundColor: isNeon ? Colors.black : Colors.transparent,
              borderColor: Colors.black,
              foregroundColor: isNeon ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBadge(String text, {IconData? icon, required Color color}) {
    return Row(
      children: [
        if (icon != null) Icon(icon, size: 18, color: color),
        if (icon != null) const SizedBox(width: 6),
        Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 12,
            color: color,
          ),
        ),
      ],
    );
  }
}
