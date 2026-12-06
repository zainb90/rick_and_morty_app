import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_app/buisiness_logic/cubit/characters_cubit.dart';
import 'package:rick_and_morty_app/constants/string.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';
import 'package:rick_and_morty_app/data/repositiry/characters_repositry.dart';
import 'package:rick_and_morty_app/data/web_services/characters_web_services.dart';
import 'package:rick_and_morty_app/presentation/screens/charachters_screen.dart';
import 'package:rick_and_morty_app/presentation/screens/character_details_screen.dart';

class AppRouter {
  late CharactersRepository charactersRepository;
  late CharactersCubit charactersCubit;
  AppRouter() {
    charactersRepository = CharactersRepository(
      charactersWebServices: CharactersWebServices(),
    );
    charactersCubit = CharactersCubit(
      charactersRepository: charactersRepository,
    );
  }

  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case characterScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (BuildContext context) => charactersCubit,
            child: CharachtersScreen(),
          ),
        );
      case characterDetailsScreen:
      final seectedCharacter = settings.arguments as Character;
        return MaterialPageRoute(
          builder: (_) =>  CharacterDetailsScreen(character: seectedCharacter,),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Center(child: Text("No Route Found")),
        );
    }
  }
}
