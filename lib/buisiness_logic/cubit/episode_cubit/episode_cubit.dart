import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:rick_and_morty_app/data/models/episodes.dart';
import 'package:rick_and_morty_app/data/repositiry/episodes_repositry.dart';

part 'episode_state.dart';

class EpisodeCubit extends Cubit<EpisodeState> {
  final EpisodesRepositry episodesRepositry;
  EpisodeCubit({required this.episodesRepositry}) : super(EpisodeInitial());
  List <Episode> myEpisodes=[];

  List<Episode> getAllEpisodes(){
    episodesRepositry.getAllEpisodes().then((episodes){
      myEpisodes=episodes;
      emit(EpisodeLoaded(episodes));
    });
    return myEpisodes;
  }
}
