import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';

import 'package:rick_and_morty_app/helper/constants/app_fonts.dart';

class AppTextStyles {
  // Logo Font: Press Start 2P

  static const TextStyle logoLarge = TextStyle(
    fontFamily: AppFonts.logoFont,
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: AppColors.appSecondry,
  );

  static const TextStyle logoMedium = TextStyle(
    fontFamily: AppFonts.logoFont,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.appSecondry,
  );
  

  // Primary Font: Open Sans
  static const TextStyle button = TextStyle(
    fontFamily: AppFonts.primaryFont,
    fontSize: 13,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle primaryLarge = TextStyle(
    fontFamily: AppFonts.primaryFont,
    fontSize: 25,
    fontWeight: FontWeight.w900,
    color: AppColors.appText,
  );
    static const TextStyle primaryLargeLight = TextStyle(
    fontFamily: AppFonts.primaryFont,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: AppColors.appText,
  );

  static const TextStyle primaryMedium = TextStyle(
    fontFamily: AppFonts.primaryFont,
    fontSize: 16,
    fontWeight: FontWeight.w800,
    color: AppColors.appText,
  );
  

  static const TextStyle label = TextStyle(
    fontFamily: AppFonts.primaryFont,
    fontSize: 16,
    fontWeight: FontWeight.w800,
   
  );
    static const TextStyle labelLite = TextStyle(
    fontFamily: AppFonts.secondaryFont,
    fontSize: 16,
    fontWeight: FontWeight.w500,
   
  );
  

  // Secondary Font: Inter

  static const TextStyle secondaryLarge = TextStyle(
    fontFamily: AppFonts.secondaryFont,
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.appText,
  );

  static const TextStyle secondaryMedium = TextStyle(
    fontFamily: AppFonts.secondaryFont,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.appTextSecondary,
  );
    static const TextStyle secondarySmall = TextStyle(
    fontFamily: AppFonts.secondaryFont,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.appPrimary,
  );
}
