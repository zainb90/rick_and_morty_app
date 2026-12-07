import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:rick_and_morty_app/data/models/characters.dart';
import 'package:rick_and_morty_app/data/repositiry/characters_repositry.dart';

part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  final CharactersRepository charactersRepository;
  CharactersCubit({required this.charactersRepository})
    : super(CharactersInitial());
  List<Character> myCharacters = [];

  Future<void> getAllCharacters() async {
    charactersRepository.getAllCharacters().then((characters) {
      emit(CharactersLoaded(characters));
    });
  }

  Future<void> getCharacterById(List<int> ids) async {
    emit(CharactersLaoding());
    charactersRepository
        .getCharactersById(ids)
        .then((characters) => emit(CharactersLoaded(characters)));
  }
}
