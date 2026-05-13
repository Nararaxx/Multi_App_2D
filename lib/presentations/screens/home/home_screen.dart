import 'package:base_2d3d_kit/presentations/screens/home/widgets/home_carousel.dart';
import 'package:base_2d3d_kit/presentations/screens/home/widgets/home_sessions_list.dart';
import 'package:base_2d3d_kit/presentations/screens/home/widgets/live_2d_widget.dart';
import 'package:base_2d3d_kit/presentations/screens/home/widgets/recommended_games_list.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/no_internet_banner.dart';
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

    final bannerData = bannerAsync.value;
    final isLoading = bannerAsync.isLoading;

    return Scaffold(
      appBar: const MyAppbar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (bannerData != null && bannerData.content.isNotEmpty)
              MarqueeWidget(
                text: bannerData.content,
                style: textTheme.labelMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12, top: 12),
              child: NoInternetBanner(),
            ),
            const Live2DWidget(),
            const SizedBox(height: 16),
            if(bannerData?.banners.isNotEmpty ?? false)
            HomeCarousel(
              banners: bannerData?.banners ?? [],
              isLoading: isLoading,
            ),
            const SizedBox(height: 12),

            const HomeSessionsList(),
            RecommendedGamesList(),
          ],
        ),
      ),
    );
  }
}
