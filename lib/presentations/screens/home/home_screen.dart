import 'package:base_2d3d_kit/presentations/screens/home/widgets/home_carousel.dart';
import 'package:base_2d3d_kit/presentations/screens/home/widgets/home_sessions_list.dart';
import 'package:base_2d3d_kit/presentations/screens/home/widgets/live_2d_widget.dart';
import 'package:base_2d3d_kit/presentations/screens/home/widgets/recommended_games_list.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/presentations/widgets/marquee_widget.dart';
import 'package:base_2d3d_kit/providers/banner_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final bannerAsync = ref.watch(bannerProvider);

    return Scaffold(
      appBar: MyAppbar(),
      body: bannerAsync.when(
        data: (bannerData) {
          return SingleChildScrollView(
            child: Column(
              children: [
                MarqueeWidget(
                  text: bannerData.content.isNotEmpty 
                      ? bannerData.content 
                      : "ကြိုဆိုပါသည်", 
                  style: textTheme.labelMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                const Live2DWidget(),
                const SizedBox(height: 12),
                HomeCarousel(banners: bannerData.banners),
                const HomeSessionsList(),
                RecommendedGamesList(),
              ],
            ),
          );
        },
        // Loading နဲ့ Error state များအတွက် handling
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text("Error: $err")),
      ),
    );
  }
}