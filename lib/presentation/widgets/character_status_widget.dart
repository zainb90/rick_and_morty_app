import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/helper/constants/app_text_style.dart';

class CharacterStatusWidget extends StatelessWidget {
  final String status;
  final double  size;
  const CharacterStatusWidget({super.key , required this.status , this.size =10});
  Color get statusColor {
    switch (status.toLowerCase()){
      case "alive":
      return AppColors.appPrimary;
      case "dead":
      return AppColors.appRed;
      default:
      return AppColors.appTextSecondary;
    }

  }
  

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: statusColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: statusColor.withValues(alpha: 0.9), blurRadius: size * 0.5, spreadRadius: 1),
          BoxShadow(color: statusColor.withValues(alpha:0.5), blurRadius: size * 1.5, spreadRadius: size * 0.3),
        ],
      ),

      ), 
      SizedBox(width: 10,),
      Text(status , style:AppTextStyles.label.copyWith(
        color: statusColor
      ) ,)

    ],);
  }
}