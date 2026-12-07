import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/helper/constants/app_text_style.dart';
import 'package:rick_and_morty_app/data/models/character_info_card_model.dart';

class CharacterGridInfoCardWidget extends StatefulWidget {
  final CharacterInfoCardModel item;
  const CharacterGridInfoCardWidget({super.key, required this.item});

  @override
  State<CharacterGridInfoCardWidget> createState() =>
      _CharacterGridInfoCardWidgetState();
}

class _CharacterGridInfoCardWidgetState
    extends State<CharacterGridInfoCardWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      margin: EdgeInsets.all(12),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.appSurface,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(widget.item.icon, color: widget.item.titleColor),
              SizedBox(width: 10),
              Text(
                widget.item.title,
                style: AppTextStyles.labelLite.copyWith(
                  color: widget.item.titleColor,
                ),
              ),
            ],
          ),
          Text(
            widget.item.value,
            style: AppTextStyles.primaryMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
