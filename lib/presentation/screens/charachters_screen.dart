import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_app/buisiness_logic/cubit/character_cubit/characters_cubit.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';
import 'package:rick_and_morty_app/presentation/widgets/character_item.dart';
import 'package:rick_and_morty_app/presentation/widgets/search_bar_widget.dart';
import 'package:rick_and_morty_app/presentation/widgets/searched_appbar.dart';
import 'package:rick_and_morty_app/presentation/widgets/show_loading_indecator.dart';
import 'package:rick_and_morty_app/presentation/widgets/status_filter_widget.dart';

class CharachtersScreen extends StatefulWidget {
  const CharachtersScreen({super.key});

  @override
  State<CharachtersScreen> createState() => _CharachtersScreenState();
}

class _CharachtersScreenState extends State<CharachtersScreen> {
  List<Character> allCharacters = [];
  List<Character>? searchedAllCharacters;
  @override
  void initState() {
    super.initState();
    BlocProvider.of<CharactersCubit>(context).getAllCharacters();
  }

  void addSearshedForItemsToSearchedList(String searchedCharacter) {
    final query = searchedCharacter.trim().toLowerCase();
    setState(() {
      if (query.isEmpty) {
        searchedAllCharacters = null;
        return;
      }
      searchedAllCharacters = allCharacters
          .where((element) => element.name.toLowerCase().startsWith(query))
          .toList();
    });
  }

  Widget blocBuilderWidget() {
    return BlocBuilder<CharactersCubit, CharactersState>(
      builder: (context, state) {
        if (state is CharactersLoaded) {
          allCharacters = state.characters;
          return buildLoadedGridView();
        } else {
          return ShowLoadingIndecator();
        }
      },
    );
  }



  Widget buildLoadedGridView() {
    final characterToShow = searchedAllCharacters ?? allCharacters;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          mainAxisSpacing: 12,
          crossAxisSpacing: 10,
        ),
        padding: const EdgeInsets.all(0),
        itemCount: characterToShow.length,
        itemBuilder: (context, index) {
          return CharacterItem(character: characterToShow[index]);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: SearchedAppbar(
        onSearchChanged: addSearshedForItemsToSearchedList,
      ),
      body: Column(
        children: [
          SearchBarWidget(
            allCharacters: allCharacters,
            onSearchChanged: (value) {},
            hintText: "Search name, gender, or rift..",
          ),
          StatusFilterWidget(),
          Expanded(child: blocBuilderWidget()),
        ],
      ),
      
    );
  }
}

