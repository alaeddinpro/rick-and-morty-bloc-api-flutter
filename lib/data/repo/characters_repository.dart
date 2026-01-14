import 'package:rickandmorty/data/models/character.dart';
import 'package:rickandmorty/data/web_servies/character_webservices.dart';

class CharactersRepository {
  final CharacterWebservices characterWebservices;

  CharactersRepository(this.characterWebservices);
  Future<List<Character>> getallcharacter() async {
    // ignore: non_constant_identifier_names
    final Characters = await characterWebservices.getallcharacter();
    return Characters.map(
      (character) => Character.fromJson(character),
    ).toList();
  }
}
