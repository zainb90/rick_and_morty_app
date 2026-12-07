import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_app/buisiness_logic/cubit/episode_cubit/episode_cubit.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/helper/constants/app_text_style.dart';
import 'package:rick_and_morty_app/data/models/episodes.dart';
import 'package:rick_and_morty_app/presentation/widgets/episode_list_view_item.dart';
import 'package:rick_and_morty_app/presentation/widgets/search_bar_widget.dart';
import 'package:rick_and_morty_app/presentation/widgets/show_loading_indecator.dart';

class EpisodesScreen extends StatefulWidget {
  const EpisodesScreen({super.key});

  @override
  State<EpisodesScreen> createState() => _EpisodesScreenState();
}

class _EpisodesScreenState extends State<EpisodesScreen> {
  List<Episode> allEpisodes = [];
  @override
  void initState() {
    super.initState();
    BlocProvider.of<EpisodeCubit>(context).getAllEpisodes();
  }

  Widget blocBuilderEpisodeWidget() {
    return BlocBuilder<EpisodeCubit, EpisodeState>(
      builder: (context, state) {
        if (state is EpisodeLoaded) {
          allEpisodes = state.episodes;
          return buildLoadedListView();
        } else {
          return ShowLoadingIndecator();
        }
      },
    );
  }

  Widget buildLoadedListView() {
    return Expanded(
      child: ListView.builder(
        itemCount: allEpisodes.length,
        itemBuilder: (context, index) {
          return EpisodeListViewItem(episode: allEpisodes[index]);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        
        backgroundColor: AppColors.appBackground,
        title: Text("Episodes Archive", style: AppTextStyles.logoLarge),
        toolbarHeight: 100,
        centerTitle: true,
      ),
      body: Column(
        children: [
          //TODO make this widget SearchBarWidget logic not working
          SearchBarWidget(
            allCharacters: [],
            onSearchChanged: (value) => {},
            hintText: "Search episode title or code ..",
          ),
          blocBuilderEpisodeWidget(),
        ],
      ),
    );
  }
}
