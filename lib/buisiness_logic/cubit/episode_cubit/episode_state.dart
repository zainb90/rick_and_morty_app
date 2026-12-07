part of 'episode_cubit.dart';

sealed class EpisodeState {}

final class EpisodeInitial extends EpisodeState {}
final class EpisodeLoaded extends EpisodeState {
  final List<Episode> episodes;

  EpisodeLoaded(this.episodes);
  
}
