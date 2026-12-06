
import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/constants/app_colors.dart';
import 'package:rick_and_morty_app/constants/app_text_style.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';

  Widget buildSliverAppBar(BuildContext context, Character character) {
    return SliverAppBar(
      expandedHeight: 350,
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.appBackground,
      leading: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Icon(
          Icons.arrow_back_ios_rounded,

          color: AppColors.appText,
          size: 30,
        ),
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
