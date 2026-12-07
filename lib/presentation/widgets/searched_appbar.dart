import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/helper/constants/app_colors.dart';
import 'package:rick_and_morty_app/helper/constants/app_text_style.dart';
import 'package:rick_and_morty_app/data/models/characters.dart';

class SearchedAppbar extends StatefulWidget implements PreferredSizeWidget {
  final ValueChanged<String> onSearchChanged;

  const SearchedAppbar({super.key, required this.onSearchChanged});

  @override
  Size get preferredSize => const Size.fromHeight(100);

  @override
  State<SearchedAppbar> createState() => _SearchedAppbarState();
}

class _SearchedAppbarState extends State<SearchedAppbar> {
  
  List<Character>? searchedAllCharacters;
  bool isSearching = false;
  final TextEditingController _searchTextController = TextEditingController();

  @override
  void dispose() {
    _searchTextController.dispose();
    super.dispose();
  }

  void _stopSearch() {
    if (!mounted) return;
    setState(() {
      isSearching = false;
    });
    _searchTextController.clear();
    widget.onSearchChanged("");
  }

  void _startSearch() {
    ModalRoute.of(
      context,
    )!.addLocalHistoryEntry(LocalHistoryEntry(onRemove: _stopSearch));
    setState(() {
      isSearching = true;
    });
  }

  void _clearSearch() {
    _searchTextController.clear();
    widget.onSearchChanged("");
  }

  Widget buildAppBarLeading() {
    return isSearching ? BackButton(color: AppColors.appSecondry) :const  SizedBox();
  }

  Widget buildSearchFeild() {
    return TextField(
      controller: _searchTextController,
      cursorColor: AppColors.appText,
      decoration: InputDecoration(
        hintText: "Find a Character",
        hintStyle: AppTextStyles.logoMedium,
        border: InputBorder.none,
      ),
      style: AppTextStyles.secondaryLarge,

      onChanged: widget.onSearchChanged,
    );
  }

  Widget buildAppBarTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Rick and Morty', style: AppTextStyles.logoLarge),
        Text(
          'Characters ',
          style: AppTextStyles.primaryLarge.copyWith(color: AppColors.appText),
        ),
      ],
    );
  }

  List<Widget> buildAppBarActions() {
    if (isSearching == true) {
      return [
        IconButton(
          onPressed: () {
            _clearSearch();
            Navigator.pop(context);
          },
          icon: Icon(Icons.clear, color: AppColors.appSecondry, size: 35),
        ),
      ];
    } else {
      return [
        IconButton(
          onPressed: () {
            _startSearch();
          },
          icon: Icon(Icons.search, color: AppColors.appSecondry, size: 35),
        ),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 100,
      leading: buildAppBarLeading(),
      title: isSearching ? buildSearchFeild() : buildAppBarTitle(),
      actions: buildAppBarActions(),
      backgroundColor: AppColors.appBackground,
    );
  }
}
