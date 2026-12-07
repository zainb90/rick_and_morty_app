import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_app/buisiness_logic/cubit/character_cubit/characters_cubit.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/helper/constants/app_text_style.dart';
import 'package:rick_and_morty_app/data/models/episodes.dart';
import 'package:rick_and_morty_app/presentation/widgets/character_item.dart';

import 'package:rick_and_morty_app/presentation/widgets/episode_badge.dart';
import 'package:rick_and_morty_app/presentation/widgets/icon_back_widget.dart';
import 'package:rick_and_morty_app/presentation/widgets/show_loading_indecator.dart';

class EpisodeDetailsScreen extends StatefulWidget {
  final Episode episode;
  const EpisodeDetailsScreen({super.key, required this.episode});

  @override
  State<EpisodeDetailsScreen> createState() => _EpisodeDetailsScreenState();
}

class _EpisodeDetailsScreenState extends State<EpisodeDetailsScreen> {
  @override
  void initState() {
    BlocProvider.of<CharactersCubit>(
      context,
    ).getCharacterById(widget.episode.charactersIds);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        backgroundColor: AppColors.appBackground,
        leadingWidth: 70,

        leading: Padding(
          padding: const EdgeInsets.only(left: 10, top: 5, bottom: 5, right: 2),
          child: IconBackWidget(onTap: () => Navigator.pop(context)),
        ),
        title: EpisodeBadge(text: widget.episode.episodeHexl),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 10.0, right: 10.0, top: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Text(
              "Ep.${widget.episode.episodeId} , AIRED ${widget.episode.episodeDate}",
              style: AppTextStyles.secondaryMedium.copyWith(
                color: AppColors.appSecondry,
              ),
            ),
            Text(
              widget.episode.episodeName,
              style: AppTextStyles.primaryLarge.copyWith(fontSize: 40),
            ),
            Divider(color: AppColors.appSecondry),
            Text(
              "CHARACTERS APPEARING  ( ${widget.episode.episodeCharacters.length} )",
              style: AppTextStyles.secondaryMedium,
            ),
            Expanded(
              child: BlocBuilder<CharactersCubit, CharactersState>(
                builder: (context, state) {
                  if (state is CharactersLoaded) {
                    return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.7,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 10,
                      ),
                      itemBuilder: (context, index) {
                        return CharacterItem(
                          character: state.characters[index],
                        );
                      },
                      itemCount: widget.episode.charactersIds.length,
                    );
                  } else {
                    return ShowLoadingIndecator();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
