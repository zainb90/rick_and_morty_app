import 'package:rick_and_morty_app/data/models/characters.dart';
import 'package:rick_and_morty_app/data/web_services/characters_web_services.dart';

class CharactersRepository {
  final CharactersWebServices charactersWebServices;

  CharactersRepository({required this.charactersWebServices});


  Future<List<Character>> getAllCharacters() async {
    final charactersResponse = await charactersWebServices.getAllCharacters();
    final List results = charactersResponse["results"];

    return results.map((char) => Character.fromJson(char)).toList();
  }

    Future<List<Character>> getCharactersById(List<int>ids) async {
    final charactersResponse = await charactersWebServices.getCharactersById(ids);
    final List results = charactersResponse;

    return results.map((char) => Character.fromJson(char)).toList();
  }

  
}
