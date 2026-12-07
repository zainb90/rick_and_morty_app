import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';

class IconBackWidget extends StatelessWidget {
   final VoidCallback onTap;
  const IconBackWidget({super.key, required this.onTap});

 

  @override
  Widget build(BuildContext context) {
    const glowColor = AppColors.appSecondry; 

    return Material(
      color: AppColors.appBackground,
      
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap ,
        child: Container(
          
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(20),
            color:AppColors.appBackground , 
            border: Border.all(color:glowColor, width: 1.5),
            boxShadow: [
              BoxShadow(
                color:glowColor.withValues(alpha: 0.35),
                blurRadius: 10,
                spreadRadius: 1,
              ),
            ],
          ),
          child: const Icon(
            Icons.chevron_left_rounded,
            color: AppColors.appText,
            size: 35,
          ),
        ),
      ),
    );
  }
}