import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_app/buisiness_logic/cubit/characters_cubit.dart';
import 'package:rick_and_morty_app/constants/app_colors.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';

class CharachtersScreen extends StatefulWidget {
  const CharachtersScreen({super.key});

  @override
  State<CharachtersScreen> createState() => _CharachtersScreenState();
}

class _CharachtersScreenState extends State<CharachtersScreen> {
  List<Character>? allCharacters;
  @override
  void initState() {
    super.initState();
    allCharacters = BlocProvider.of<CharactersCubit>(
      context,
    ).getAllCharacters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment:CrossAxisAlignment.start ,
          children: [

             Text(
                'Rick and Morty',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.appSecondry,
                  fontWeight: FontWeight.bold,
                ),
              ),
            
            Text(
            'Characters ',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppColors.appText,
              fontWeight: FontWeight.bold,
            ),
                        ),
          ],
        ),
        backgroundColor: AppColors.appBackground,
      ),
    );
  }
}
