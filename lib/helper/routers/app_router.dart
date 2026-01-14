import 'package:rickandmorty/business_logic/cubit/characters_cubit.dart';
import 'package:rickandmorty/constants/strings.dart';
import 'package:rickandmorty/data/repo/characters_repository.dart';
import 'package:rickandmorty/data/web_servies/character_webservices.dart';
import 'package:rickandmorty/presentation/screens/character_screen.dart';
import 'package:rickandmorty/presentation/screens/characterdetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/character.dart';

class AppRouter {
  late CharactersRepository charactersRepository;
  late CharactersCubit charactersCubit;
  AppRouter() {
    charactersRepository = CharactersRepository(CharacterWebservices());
    charactersCubit = CharactersCubit(charactersRepository);
  }
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Characterscreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (BuildContext context) => charactersCubit,
            child: CharacterScreen(),
          ),
        );

      case Characterdetailsscreen:
        final selectedcharacter = settings.arguments as Character;
        return MaterialPageRoute(
          builder: (_) =>
              Characterdetails(selectedcharacter: selectedcharacter),
        );
    }
  }
}
