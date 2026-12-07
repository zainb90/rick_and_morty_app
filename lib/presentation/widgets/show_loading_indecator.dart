import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';

class ShowLoadingIndecator extends StatelessWidget {
  const ShowLoadingIndecator({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      
      child: CircularProgressIndicator(color: AppColors.appSecondry),
    );
  }
}
