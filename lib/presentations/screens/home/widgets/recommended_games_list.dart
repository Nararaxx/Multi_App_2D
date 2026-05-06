import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/recommended_game_model.dart';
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
      imageUrl:
          "https://images.unsplash.com/photo-1595429035839-c99c298ffdde?q=80&w=764&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    ),
    RecommendedGameModel(id: 3, name: "Game 3", imageUrl: null),
    RecommendedGameModel(id: 4, name: "Game 4", imageUrl: null),
    RecommendedGameModel(
      id: 5,
      name: "Game 5",
      imageUrl:
          "https://images.unsplash.com/photo-1595429035839-c99c298ffdde?q=80&w=764&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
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
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: .2),
                        ),
                        shape: BoxShape.circle,
                        color: Colors.grey[200],
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: game.imageUrl != null
                              ? NetworkImage(game.imageUrl!)
                              : const AssetImage('assets/images/logo.png')
                                    as ImageProvider,
                        ),
                      ),
                    ),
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
