import 'package:flutter/material.dart';

import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/helper/constants/app_text_style.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';
import 'package:rick_and_morty_app/presentation/widgets/build_character_episodes_list.dart';
import 'package:rick_and_morty_app/presentation/widgets/build_character_grid_info.dart';
import 'package:rick_and_morty_app/presentation/widgets/build_character_sliver_app_bar.dart';

class CharacterDetailsScreen extends StatelessWidget {
  final Character character;
  const CharacterDetailsScreen({super.key, required this.character});

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: AppColors.appBackground,
      body: CustomScrollView(
        slivers: [
          buildCharacterSliverAppBar(context, character),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text("BIOMETRIC & SPATIAL DOSSIER" , style: AppTextStyles.secondaryMedium,),
            ),
          ),
          BuildCharacterGridInfo(character: character),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text("TIMELINE APPERANCES " , style: AppTextStyles.secondaryMedium,),
            ),
          ),
          BuildCharacterEpisodesList(character: character,)
        ],
      ),
    );
  }
}
