import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/buisiness_logic/cubit/character_cubit/characters_cubit.dart';
import 'package:rick_and_morty_app/buisiness_logic/cubit/episode_cubit/episode_cubit.dart';
import 'package:rick_and_morty_app/helper/constants/string.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';
import 'package:rick_and_morty_app/data/models/episodes.dart';
import 'package:rick_and_morty_app/data/repositiry/characters_repositry.dart';
import 'package:rick_and_morty_app/data/repositiry/episodes_repositry.dart';
import 'package:rick_and_morty_app/presentation/screens/character_details_screen.dart';
import 'package:rick_and_morty_app/presentation/screens/episode_details_screen.dart';
import 'package:rick_and_morty_app/presentation/screens/home_screen.dart';

class AppRouter {
  late CharactersRepository charactersRepository;
  late CharactersCubit charactersCubit;
  late EpisodesRepositry episodesRepositry;
  late EpisodeCubit episodeCubit;

  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case homeScreen:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      // case characterScreen:
      //   return MaterialPageRoute(builder: (_) => CharachtersScreen());
      case characterDetailsScreen:
        final sectedCharacter = settings.arguments as Character;
        return MaterialPageRoute(
          builder: (_) => CharacterDetailsScreen(character: sectedCharacter),
        );
      case episodeDetailsScreen:
        final selectedEpisode = settings.arguments as Episode;
        return MaterialPageRoute(
          builder: (context) => EpisodeDetailsScreen(episode: selectedEpisode),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Center(child: Text("No Route Found")),
        );
    }
  }
}
