import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_app/buisiness_logic/cubit/character_cubit/characters_cubit.dart';
import 'package:rick_and_morty_app/buisiness_logic/cubit/episode_cubit/episode_cubit.dart';
import 'package:rick_and_morty_app/constants/string.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';
import 'package:rick_and_morty_app/data/repositiry/characters_repositry.dart';
import 'package:rick_and_morty_app/data/repositiry/episodes_repositry.dart';
import 'package:rick_and_morty_app/data/web_services/characters_web_services.dart';
import 'package:rick_and_morty_app/data/web_services/episodes_web_sevices.dart';
import 'package:rick_and_morty_app/presentation/screens/charachters_screen.dart';
import 'package:rick_and_morty_app/presentation/screens/character_details_screen.dart';
import 'package:rick_and_morty_app/presentation/screens/home_screen.dart';

class AppRouter {
  late CharactersRepository charactersRepository;
  late CharactersCubit charactersCubit;
  late EpisodesRepositry episodesRepositry;
  late EpisodeCubit episodeCubit;
  AppRouter() {
    charactersRepository = CharactersRepository(
      charactersWebServices: CharactersWebServices(),
    );
    charactersCubit = CharactersCubit(
      charactersRepository: charactersRepository,
    );
    episodesRepositry=EpisodesRepositry(episodesWebSevices: EpisodesWebSevices());
    episodeCubit=EpisodeCubit(episodesRepositry:episodesRepositry);
  }


  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case homeScreen:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: charactersCubit),
              BlocProvider.value(value: episodeCubit),
            ],
            child: HomeScreen(),
          ),
        );
      case characterScreen:
        return MaterialPageRoute(builder: (_) => CharachtersScreen());
      case characterDetailsScreen:
        final seectedCharacter = settings.arguments as Character;
        return MaterialPageRoute(
          builder: (_) => CharacterDetailsScreen(character: seectedCharacter),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Center(child: Text("No Route Found")),
        );
    }
  }
}
