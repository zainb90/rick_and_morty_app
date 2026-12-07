import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/helper/constants/app_text_style.dart';
import 'package:rick_and_morty_app/helper/constants/string.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';
import 'package:rick_and_morty_app/presentation/widgets/character_status_widget.dart';

class CharacterItem extends StatelessWidget {
  final Character character;

  const CharacterItem({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(5),
      padding: const EdgeInsets.all(5),

      decoration: BoxDecoration(
        color: AppColors.appSurface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        onTap:()=> Navigator.pushNamed(context,arguments: character, characterDetailsScreen ),

        child: Hero(
          tag:character.charId ,
          child: GridTile(
            child: Padding(
              padding: const EdgeInsets.only(right: 10.0, left: 10.0 , top :16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    clipBehavior: Clip.antiAlias,
          
                    decoration: BoxDecoration(
                      color: AppColors.appBackground,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    height: 180,
                    child: character.image.isNotEmpty
                        ? FadeInImage.assetNetwork(
                            width: double.infinity,
                            placeholder: "lib/assets/images/loading.gif",
                            image: character.image,
                            fit: BoxFit.cover,
                          )
                        : Image.asset(
                            "lib/assets/images/Placeholder.gif",
                            fit: BoxFit.cover,
                          ),
                  ),
                  SizedBox(height: 10),
                  Text(character.name, maxLines: 1, overflow: TextOverflow.ellipsis,style: AppTextStyles.primaryMedium),
                  Text(character.species, style: AppTextStyles.secondaryMedium),
                 CharacterStatusWidget(status: character.status)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
