
import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/helper/constants/app_icons.dart';
import 'package:rick_and_morty_app/helper/constants/app_text_style.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';

  Widget buildCharacterSliverAppBar(BuildContext context, Character character) {
    return SliverAppBar(
      expandedHeight: 350,
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.appBackground,
      leading: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: AppIcons.appBackIcon,
      ),
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        title: Text(character.name, style: AppTextStyles.primaryLargeLight),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: character.charId,
              child: Container(
                margin: EdgeInsets.only(right: 40, left: 40),

                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(40),
                  child: Image.network(character.image, fit: BoxFit.cover),
                ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [Colors.transparent, AppColors.appBackground],
                  radius: 0.88,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
