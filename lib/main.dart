import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_app/app_router.dart';
import 'package:rick_and_morty_app/buisiness_logic/cubit/character_cubit/characters_cubit.dart';
import 'package:rick_and_morty_app/buisiness_logic/cubit/episode_cubit/episode_cubit.dart';
import 'package:rick_and_morty_app/data/repositiry/characters_repositry.dart';
import 'package:rick_and_morty_app/data/repositiry/episodes_repositry.dart';
import 'package:rick_and_morty_app/data/web_services/characters_web_services.dart';
import 'package:rick_and_morty_app/data/web_services/episodes_web_sevices.dart';


void main() {
  final charactersRepository = CharactersRepository(
      charactersWebServices: CharactersWebServices(),
    );
    final charactersCubit = CharactersCubit(
      charactersRepository: charactersRepository,
    );
    final episodesRepositry = EpisodesRepositry(
      episodesWebSevices: EpisodesWebSevices(),
    );
    final episodeCubit = EpisodeCubit(episodesRepositry: episodesRepositry);
  
  runApp( MultiBlocProvider(
            providers: [
              BlocProvider.value(value: charactersCubit),
              BlocProvider.value(value: episodeCubit),
            ],
            child: RickAndMortyApp(appRouter: AppRouter(),
          )));
}

class RickAndMortyApp extends StatelessWidget {
  final AppRouter appRouter ;
   const RickAndMortyApp({super.key, required this.appRouter});
  
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     
      onGenerateRoute: appRouter.generateRoute,
    );
  }
}
