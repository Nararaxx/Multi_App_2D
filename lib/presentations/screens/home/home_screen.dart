import 'package:base_2d3d_kit/presentations/screens/home/widgets/home_carousel.dart';
import 'package:base_2d3d_kit/presentations/screens/home/widgets/home_sessions_list.dart';
import 'package:base_2d3d_kit/presentations/screens/home/widgets/recommended_games_list.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/presentations/widgets/marquee_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: const MyAppbar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MarqueeWidget(
              text: "ကျေးဇူးတင်ပါသည်။",
              style: textTheme.labelMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 12,),
            HomeCarousel(),
            HomeSessionsList(),
            RecommendedGamesList()
          ],
        ),
      ),
    );
  }
}
