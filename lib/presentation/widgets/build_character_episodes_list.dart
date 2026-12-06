import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/constants/app_colors.dart';
import 'package:rick_and_morty_app/constants/app_text_style.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';

class BuildCharacterEpisodesList extends StatelessWidget {
  final Character character;
  const BuildCharacterEpisodesList({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    final episodeIds = character.episodes.map((url) {
      return url.split('/').last;
    }).toList();
    return SliverList.builder(
      itemCount: character.episodes.length,
      itemBuilder: (context, index) {
        return Container(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          margin: EdgeInsets.all(12),
          height: 85,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppColors.appSurface,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Episode ${episodeIds[index]}",
                    style: AppTextStyles.primaryLargeLight,
                  ),
                ],
              ),
              Icon(Icons.arrow_forward_ios_outlined , color: AppColors.appTextSecondary,)
            ],
          ),
        );
      },
    );
  }
}
