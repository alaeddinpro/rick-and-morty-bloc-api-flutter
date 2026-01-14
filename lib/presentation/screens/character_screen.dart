import 'package:rickandmorty/business_logic/cubit/characters_cubit.dart';
import 'package:rickandmorty/constants/colors.dart';
import 'package:rickandmorty/presentation/widgets/character_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline/flutter_offline.dart';

import '../../data/models/character.dart';

class CharacterScreen extends StatefulWidget {
  const CharacterScreen({super.key});

  @override
  State<CharacterScreen> createState() => _CharacterScreenState();
}

class _CharacterScreenState extends State<CharacterScreen> {
  List<Character>? allCharacters;
  List<Character>? searchCharacters;
  bool issearching = false;
  final searchController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    allCharacters = BlocProvider.of<CharactersCubit>(context).getallcharacter();
  }

  void addsearcheditemtosearchedlist(String searchedcharacter) {
    searchCharacters = allCharacters!
        .where(
          (character) => character.name.toLowerCase().startsWith(
            searchedcharacter.toLowerCase(),
          ),
        )
        .toList();
    setState(() {});
  }

  Widget buildsearchwidget() {
    return TextField(
      controller: searchController,
      style: TextStyle(color: Mycolors.mygrey, fontSize: 18),
      onChanged: (value) {
        addsearcheditemtosearchedlist(value);
      },
      decoration: InputDecoration(
        hintText: 'Search',
        hintStyle: TextStyle(color: Mycolors.mygrey, fontSize: 18),
        border: InputBorder.none,
      ),
    );
  }

  Widget buildblocwidget() {
    return BlocBuilder<CharactersCubit, CharactersState>(
      builder: (context, state) {
        if (state is CharactersLoaded) {
          allCharacters = (state).characters;
          return buildloadedlistwidget();
        } else {
          return showLoadingIndicator();
        }
      },
    );
  }

  Widget showLoadingIndicator() {
    return Center(child: CircularProgressIndicator(color: Mycolors.myyellow));
  }

  Widget buildloadedlistwidget() {
    return SingleChildScrollView(
      child: Container(
        color: Mycolors.mygrey,
        child: Column(children: [buildCharacterlist()]),
      ),
    );
  }

  Widget buildCharacterlist() {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2 / 3,
        crossAxisSpacing: 1,
        mainAxisSpacing: 1,
      ),
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: searchController.text.isEmpty
          ? allCharacters!.length
          : searchCharacters!.length,
      itemBuilder: (context, index) {
        return CharacterItem(
          character: searchController.text.isEmpty
              ? allCharacters![index]
              : searchCharacters![index],
        );
      },
    );
  }

  List<Widget> buildappbarActions() {
    if (issearching) {
      return [
        IconButton(
          onPressed: () {
            _clearsearch();
            Navigator.pop(context);
          },
          icon: Icon(Icons.clear, color: Mycolors.mygrey),
        ),
      ];
    } else {
      return [
        IconButton(
          onPressed: _startsearching,
          icon: Icon(Icons.search, color: Mycolors.mygrey),
        ),
      ];
    }
  }

  void _startsearching() {
    ModalRoute.of(
      context,
    )!.addLocalHistoryEntry(LocalHistoryEntry(onRemove: _stopsearching));
    setState(() {
      issearching = true;
    });
  }

  void _stopsearching() {
    _clearsearch();
    setState(() {
      issearching = false;
    });
  }

  void _clearsearch() {
    setState(() {
      issearching = false;
      searchController.clear();
    });
  }

  Widget _buildAppbartitle() {
    return Text('Characters', style: TextStyle(color: Mycolors.mygrey));
  }

  Widget buildNoInternetWidget() {
    return Center(
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            SizedBox(height: 100),
            Text(
              'No internet connection',
              style: TextStyle(fontSize: 22, color: Mycolors.mygrey),
            ),
            Image.asset('assets/images/nointernet.png'),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Mycolors.myyellow,
        title: issearching ? buildsearchwidget() : _buildAppbartitle(),
        actions: buildappbarActions(),
      ),
      body: OfflineBuilder(
        connectivityBuilder:
            (
              BuildContext context,
              List<ConnectivityResult> connectivity,
              Widget child,
            ) {
              final bool connected = !connectivity.contains(
                ConnectivityResult.none,
              );
              if (connected) {
                return buildblocwidget();
              } else {
                return buildNoInternetWidget();
              }
            },
        child: showLoadingIndicator(),
      ),
    );
  }
}
