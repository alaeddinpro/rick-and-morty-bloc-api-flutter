import 'package:bloc/bloc.dart';
import 'package:rickandmorty/data/repo/characters_repository.dart';
import 'package:meta/meta.dart';

import '../../data/models/character.dart';

part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  final CharactersRepository charactersRepository;

  List<Character> characters = [];
  CharactersCubit(this.charactersRepository) : super(CharactersInitial());

  List<Character> getallcharacter() {
    charactersRepository.getallcharacter().then((characters) {
      emit(CharactersLoaded(characters));
      this.characters = characters;
    });
    return characters;
  }
}
