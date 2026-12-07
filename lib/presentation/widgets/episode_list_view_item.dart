import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/helper/constants/app_text_style.dart';
import 'package:rick_and_morty_app/helper/constants/string.dart';
import 'package:rick_and_morty_app/data/models/episodes.dart';
import 'package:rick_and_morty_app/presentation/widgets/episode_badge.dart';

class EpisodeListViewItem extends StatelessWidget {
  final Episode episode;
  const EpisodeListViewItem({super.key, required this.episode});

  @override
  Widget build(BuildContext context) {
    int numChar = episode.episodeCharacters.length;

    return InkWell(
      splashColor: AppColors.appPrimary,
      highlightColor: AppColors.appSecondry,
      splashFactory: InkRipple.splashFactory,
      borderRadius: BorderRadius.circular(20),
      

     
      onTap: () {
        Navigator.pushNamed(context,arguments: episode, episodeDetailsScreen );
      }, 
      child: Container(
        height: 150,
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.appSurface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                EpisodeBadge(text: episode.episodeHexl),
                Text(
                  episode.episodeDate,
                  style: AppTextStyles.secondarySmall.copyWith(
                    color: AppColors.appTextSecondary,
                  ),
                ),
              ],
            ),
            Text(
              episode.episodeName,
              style: AppTextStyles.primaryLargeLight,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.person_2_outlined, color: AppColors.appSecondry),
                    Text(
                      "$numChar Featured Travelers",
                      style: AppTextStyles.secondarySmall.copyWith(
                        color: AppColors.appSecondry,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      "Details",
                      style: AppTextStyles.secondarySmall.copyWith(
                        color: AppColors.appText,
                      ),
                    ),
                    Icon(Icons.keyboard_arrow_right_sharp, color: AppColors.appPrimary,)
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
