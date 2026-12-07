import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/presentation/screens/charachters_screen.dart';
import 'package:rick_and_morty_app/presentation/screens/episodes_screen.dart';
import 'package:rick_and_morty_app/presentation/widgets/build_bottom_navigation_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  List<Widget> screens = [CharachtersScreen(), EpisodesScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_selectedIndex],
      bottomNavigationBar: BuildBottomNavigationBar(selectedIndex: _selectedIndex, onTap: (index){
        setState(() {
          _selectedIndex=index;
          debugPrint("selected index : $_selectedIndex");
        });

      },),
    );
  }
}
