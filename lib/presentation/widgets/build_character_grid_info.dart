import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/data/models/character_info_card_model.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';
import 'package:rick_and_morty_app/presentation/widgets/character_grid_info_card_widget.dart';

class BuildCharacterGridInfo extends StatelessWidget {
  final Character character;
  const BuildCharacterGridInfo({super.key, required this.character});

  List<CharacterInfoCardModel> get characterInfoItems {
    return [
      CharacterInfoCardModel(
        icon: Icons.science_outlined,
        title: 'Species',
        value: character.species,
        titleColor: AppColors.appSecondry,
      ),
      CharacterInfoCardModel(
        icon: Icons.person_2_outlined,
        title: 'Gender',
        value: character.gender,
        titleColor: AppColors.appPrimary,
      ),
      CharacterInfoCardModel(
        icon: Icons.location_history,
        title: 'Origin',
        value: character.origin["name"],
        titleColor: AppColors.appSecondry,
      ),
      CharacterInfoCardModel(
        icon: Icons.person_2_outlined,
        title: 'Status',
        value: character.status,
        titleColor: AppColors.appPrimary,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        childCount: characterInfoItems.length,
        (context, index) {
          final item = characterInfoItems[index];
          return CharacterGridInfoCardWidget(item: item);
        },
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 100,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
      ),
    );
  }
}
