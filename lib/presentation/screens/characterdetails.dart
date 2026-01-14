import 'package:rickandmorty/data/models/character.dart';
import 'package:flutter/material.dart';

import '../../constants/colors.dart';

class Characterdetails extends StatelessWidget {
  final Character selectedcharacter;
  const Characterdetails({super.key, required this.selectedcharacter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Mycolors.mygrey,

      body: CustomScrollView(
        slivers: [
          buildsliverAppBar(),
          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                margin: EdgeInsets.fromLTRB(14, 14, 14, 0),
                padding: EdgeInsets.all(8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    characterInfo('Species', selectedcharacter.species),
                    buildDivider(250),
                    characterInfo('Gender', selectedcharacter.gender),
                    buildDivider(240),
                    characterInfo('Location', selectedcharacter.location.name),
                    buildDivider(220),
                    characterInfo(
                      'Episodes',
                      selectedcharacter.episode.join('/'),
                    ),
                    buildDivider(180),
                    characterInfo('Status', selectedcharacter.status),
                    buildDivider(270),
                    SizedBox(height: 20),
                  ],
                ),
              ),
              SizedBox(height: 400),
            ]),
          ),
        ],
      ),
    );
  }

  Widget buildDivider(double endIndent) {
    return Divider(color: Mycolors.myyellow, height: 30, endIndent: endIndent);
  }

  Widget characterInfo(String title, String value) {
    return RichText(
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        children: [
          TextSpan(
            text: '$title: ',
            style: TextStyle(
              color: Mycolors.mywhite,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: value,
            style: TextStyle(color: Mycolors.mywhite, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget buildsliverAppBar() {
    return SliverAppBar(
      expandedHeight: 600,
      pinned: true,
      stretch: true,
      backgroundColor: Mycolors.mygrey,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          selectedcharacter.name,
          style: TextStyle(color: Mycolors.mywhite),
        ),

        background: Hero(
          tag: selectedcharacter.charId,
          child: Image.network(selectedcharacter.image, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
