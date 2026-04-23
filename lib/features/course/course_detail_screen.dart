import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CourseDetailScreen extends StatelessWidget {
  const CourseDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Video Preview Section
            Stack(
              children: [
                Container(
                  height: 300,
                  decoration: const BoxDecoration(
                    image: DecorationImage(image: NetworkImage('course_preview_url'), fit: BoxFit.cover),
                  ),
                  child: Center(
                    child: CircleAvatar(
                      backgroundColor: Colors.white.withValues(alpha: 0.3),
                      radius: 30,
                      child: const Icon(Icons.play_arrow, color: Colors.white, size: 40),
                    ),
                  ),
                ),
                Positioned(top: 50, left: 20, child: CircleAvatar(backgroundColor: Colors.white, child: BackButton())),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(20)),
                    child: const Text("Trending", style: TextStyle(color: AppColors.primary, fontSize: 12)),
                  ),
                  const SizedBox(height: 12),
                  const Text("Complete Web Development", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Text("3 in 1 Course: Learn to design websites with Figma...", style: TextStyle(color: AppColors.textSecondary)),
                  const SizedBox(height: 20),
                  // Info Grid (Created by, Language, etc.)
                  const InfoRow(label: "Created by", value: "Vako Shvili"),
                  const InfoRow(label: "Language", value: "English"),
                  const SizedBox(height: 100), // Space for bottom bar
                ],
              ),
            ),
          ],
        ),
      ),
      // Bottom Buy Now Bar
      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        height: 100,
        decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: AppColors.background))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Total Price", style: TextStyle(color: AppColors.textSecondary)),
                Text("BDT 8200.00", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primary)),
              ],
            ),
            SizedBox(
              width: 180,
              child: ElevatedButton(onPressed: () {}, child: const Text("Buy now")),
            )
          ],
        ),
      ),
    );
  }
}

// Reusable Small Info Row
class InfoRow extends StatelessWidget {
  final String label, value;
  const InfoRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}