import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_app/buisiness_logic/cubit/episode_cubit/episode_cubit.dart';

import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/helper/constants/app_text_style.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';
import 'package:rick_and_morty_app/helper/constants/string.dart';

class BuildCharacterEpisodesList extends StatelessWidget {
  final Character character;

  const BuildCharacterEpisodesList({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: character.episodes.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () async {
            final episodeUrl = character.episodes[index];
            final episode = await context.read<EpisodeCubit>().getEpisodeByUrl(
              episodeUrl,
            );
            if (!context.mounted) return;
            Navigator.pushNamed(
              context,
              episodeDetailsScreen,
              arguments: episode,
            );
          },
          child: Container(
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
                      "Episode ${character.episodsId[index]}",
                      style: AppTextStyles.primaryLargeLight,
                    ),
                  ],
                ),
                Icon(
                  Icons.arrow_forward_ios_outlined,
                  color: AppColors.appTextSecondary,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
