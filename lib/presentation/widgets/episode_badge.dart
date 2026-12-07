import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/helper/constants/app_text_style.dart';

class EpisodeBadge extends StatelessWidget {
  final String text;
  const EpisodeBadge({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.appPrimary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: AppColors.appPrimary, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.appPrimary.withValues(alpha: 0.15),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Text(text, style: AppTextStyles.secondarySmall),
    );
  }
}
