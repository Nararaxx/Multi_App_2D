import 'package:base_2d3d_kit/models/recommended_game_model.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/render_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RecommendedGamesList extends StatelessWidget {
  RecommendedGamesList({super.key});

  final List<RecommendedGameModel> games = [
    RecommendedGameModel(id: 1, name: "Game 1", imageUrl: null),
    RecommendedGameModel(
      id: 2,
      name: "Game 2",
      imageUrl: "assets/images/logo_bg.png",
    ),
    RecommendedGameModel(id: 3, name: "Game 3", imageUrl: null),
    RecommendedGameModel(id: 4, name: "Game 4", imageUrl: null),
    RecommendedGameModel(
      id: 5,
      name: "Game 5",
      imageUrl: "assets/images/logo_bg.png",
    ),
    RecommendedGameModel(id: 6, name: "Game 6", imageUrl: null),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "recommended_games".tr(),
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: games.length,
            itemBuilder: (context, index) {
              final game = games[index];
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Column(
                  children: [
                    RenderImage(imageUrl: game.imageUrl ?? "", height: 50, width: 50, borderRadius: 25,),
                    const SizedBox(height: 8),
                    Text(game.name, style: GoogleFonts.poppins(fontSize: 12)),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
