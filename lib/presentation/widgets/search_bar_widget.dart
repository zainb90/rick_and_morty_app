import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/helper/constants/app_text_style.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';

class SearchBarWidget extends StatefulWidget {
  final List<Character> allCharacters;
  final ValueChanged<List> onSearchChanged;
  final String hintText;
  const SearchBarWidget({
    super.key,
    required this.allCharacters,
    required this.onSearchChanged,
    required this.hintText
  });

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  List<Character> searchedCharacters = [];
  final TextEditingController _searchTextController = TextEditingController();
  bool isSearching = false;

  @override
  void dispose() {
    _searchTextController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: SearchBar(
        controller: _searchTextController,
        backgroundColor: WidgetStatePropertyAll(AppColors.appSurface),
        leading: Icon(Icons.search, color: AppColors.appTextSecondary),
        hintText: widget.hintText,
        hintStyle: WidgetStatePropertyAll(AppTextStyles.secondaryMedium),
        padding: WidgetStatePropertyAll(EdgeInsetsGeometry.only(left: 16)),
        textStyle: WidgetStatePropertyAll(AppTextStyles.primaryMedium),

        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(15),
          ),
        ),
        onChanged: (query) {
          final results = multiFeildSearch(widget.allCharacters, query);
          setState(() {
            isSearching = query.trim().isNotEmpty;
            searchedCharacters = results;
          });
          widget.onSearchChanged(results);
        },
      ),
    );
  }

  List<Character> multiFeildSearch(
    List<Character> allCharacters,
    String query,
  ) {
    final searedQuery = query.trim().toLowerCase();
    if (searedQuery.isEmpty) {
      return [];
    }
    return allCharacters.where((character) {
      return character.name.toLowerCase().contains(searedQuery) ||
          character.gender.toLowerCase().contains(searedQuery) ||
          character.species.toLowerCase().contains(searedQuery) ||
          character.status.toLowerCase().contains(searedQuery) ||
          character.type.toLowerCase().contains(searedQuery);
    }).toList();
  }
}
