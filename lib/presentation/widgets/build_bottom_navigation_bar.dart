import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/helper/constants/app_text_style.dart';

class BuildBottomNavigationBar extends StatelessWidget {
    final int selectedIndex;
    final ValueChanged <int> onTap;
  const BuildBottomNavigationBar({super.key, required this.selectedIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: AppColors.appBackground,
      selectedItemColor: AppColors.appPrimary,
      unselectedItemColor: AppColors.appTextSecondary,
      selectedLabelStyle: AppTextStyles.button,
      unselectedLabelStyle: AppTextStyles.button,
      items: [
        BottomNavigationBarItem(
          label: "Characters",
          icon: Icon(Icons.people_alt),
        ),
        BottomNavigationBarItem(label: "Episodes", icon: Icon(Icons.tv)),
      ],
      currentIndex: selectedIndex,
       onTap: onTap ,
     
    );
  }
}
