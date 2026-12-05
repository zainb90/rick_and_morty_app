import 'package:rick_and_morty_app/data/models/characters.dart';
import 'package:rick_and_morty_app/data/web_services/characters_web_services.dart';

class CharactersRepository {

  final CharactersWebServices charactersWebServices;

  CharactersRepository({required this.charactersWebServices});
  Future<dynamic> getAllCharacters() async{
    final characters = await charactersWebServices.getAllCharacters();
    return characters.map((char)=>  Character.fromJson(char)).toList();
  }
}