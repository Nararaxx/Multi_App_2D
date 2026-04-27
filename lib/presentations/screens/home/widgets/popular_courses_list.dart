import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:billion_mobile/models/course_model.dart';
import 'package:billion_mobile/presentations/widgets/app_button.dart';
import 'package:billion_mobile/providers/auth_provider.dart';
import 'package:billion_mobile/providers/course_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PopularCoursesList extends ConsumerWidget {
  const PopularCoursesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appTextTheme = Theme.of(context).textTheme;
    final coursesAsync = ref.watch(coursesProvider);

    return Column(
      children: [
                Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Popular Courses",
                style: appTextTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: ()=> context.push("/courses"),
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
        coursesAsync.when(
          // Loading ဖြစ်နေချိန်မှာ Skeletonizer ကို သုံးမယ်
          loading: () => Skeletonizer(
            enabled: true,
            child: _buildCourseListView(_getDummyCourses()),
          ),
          // Error ဖြစ်ရင် ပြမယ့် UI
          error: (err, stack) => Padding(
            padding: const EdgeInsets.all(20.0),
            child: Center(child: Text('Error: $err')),
          ),
          // Data ရလာတဲ့အခါ ပြမယ့် UI
          data: (courses) {
            if (courses.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text('No courses available'),
                ),
              );
            }
            return _buildCourseListView(courses);
          },
        ),
      ],
    );
  }

  // Common ListView widget for both loading and data states
  Widget _buildCourseListView(List<CourseModel> courses) {
    return ListView.builder(
      shrinkWrap: true, // Error ဖြေရှင်းရန် အရေးကြီးသည်
      physics:
          const NeverScrollableScrollPhysics(), // Scroll ငြိခြင်းကို ကာကွယ်ရန်
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        final Color cardColor = index.isEven
            ? AppColors.primaryLight
            : Colors.white;

        return CourseCard(
          course: course,
          index: index,
          bgColor: cardColor,
          onTap: () => context.push("/courses/${course.id}"),
        );
      },
    );
  }

  // Skeletonizer အတွက် နေရာစာယူပေးမယ့် Dummy Data
  List<CourseModel> _getDummyCourses() {
    return List.generate(
      3,
      (index) => CourseModel(
        id: 0,
        title: '...',
        body: '....',
        teacherName: '...',
        categoryName: '...',
        totalVideos: 0,
      ),
    );
  }
}

class CourseCard extends ConsumerWidget {
  final CourseModel course;
  final int index;
  final Color bgColor;
  final VoidCallback? onTap;

  const CourseCard({
    super.key,
    required this.course,
    required this.index,
    required this.bgColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final appTextTheme = Theme.of(context).textTheme;
    final bool isNeon = bgColor == AppColors.primaryLight;

    // UI Colors
    final Color mainTextColor = Colors.black;
    final Color secondaryTextColor = isNeon
        ? Colors.black.withValues(alpha: 0.7)
        : Colors.black54;
    final Color iconBoxBorder = isNeon
        ? Colors.black.withValues(alpha: 0.2)
        : Colors.black.withValues(alpha: 0.1);

    void handleTap() {
      final status = authState.value?.status;

      if (status == AuthStatus.authenticated) {
        onTap?.call();
      } else {
        context.push("/login");
      }
    }

    return GestureDetector(
      onTap: handleTap,
      child: Container(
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
                // Skeletonizer က စာသားနေရာမှာ မျဉ်းကြောင်းလေးတွေပြပေးမယ်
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
              course.categoryName.toUpperCase(),
              style: appTextTheme.labelMedium?.copyWith(
                color: secondaryTextColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              course.title,
              style: appTextTheme.headlineMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.teacherName,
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
                  "${course.totalVideos} Videos",
                  color: mainTextColor,
                  icon: PhosphorIcons.playCircle(),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Skeleton.ignore(
              child: SizedBox(
                height: 40,
                child: AppButton(
                  width: double.infinity,
                  borderRadius: 30,
                  text: "Learn More",
                  onPressed: handleTap,
                  variant: isNeon
                      ? AppButtonVariant.filled
                      : AppButtonVariant.outlined,
                  backgroundColor: isNeon ? Colors.black : Colors.transparent,
                  borderColor: Colors.black,
                  foregroundColor: isNeon ? Colors.white : Colors.black,
                ),
              ),
            ),
          ],
        ),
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
