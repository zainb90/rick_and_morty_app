import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:rick_and_morty_app/data/models/episodes.dart';
import 'package:rick_and_morty_app/data/repositiry/episodes_repositry.dart';

part 'episode_state.dart';

class EpisodeCubit extends Cubit<EpisodeState> {
  final EpisodesRepositry episodesRepositry;
  EpisodeCubit({required this.episodesRepositry}) : super(EpisodeInitial());
  List<Episode> myEpisodes = [];

  Future<void> getAllEpisodes() async {
    final episodes = await episodesRepositry.getAllEpisodes();

    myEpisodes = episodes;
    emit(EpisodeLoaded(episodes));
  }

  Future<Episode> getEpisodeByUrl(String url) async {
    return await episodesRepositry.getEpisodeByUrl(url);
  }
}
