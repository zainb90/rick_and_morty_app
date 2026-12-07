import 'package:rick_and_morty_app/data/models/episodes.dart';
import 'package:rick_and_morty_app/data/web_services/episodes_web_sevices.dart';

class EpisodesRepositry {
  final EpisodesWebSevices episodesWebSevices;
  EpisodesRepositry({required this.episodesWebSevices});


  Future <List<Episode>> getAllEpisodes()async{
    final episodesRepositry = await episodesWebSevices.getAllEpisodes();
    final List results = episodesRepositry["results"];

    return results.map((epis)=> Episode.fromJson(epis)).toList();
  }

    Future <List<Episode>> getEpisodesById()async{
    final episodesRepositry = await episodesWebSevices.getAllEpisodes();
    final List results = episodesRepositry;

    return results.map((epis)=> Episode.fromJson(epis)).toList();
  }
  Future<Episode> getEpisodeByUrl(String url) async {
  final result = await episodesWebSevices.getEpisodeByUrl(url);

  return Episode.fromJson(result);
}



}