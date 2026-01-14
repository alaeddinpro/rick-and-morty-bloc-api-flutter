import 'location.dart';

class Character {
  final int charId;
  final String name;
  final String status;
  final String species;
  final String gender;
  final String image;
  final List<String> episode;
  final Location location;

  Character({
    required this.charId,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.image,
    required this.episode,
    required this.location,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    // Extract episode numbers from URLs
    List<String> episodeUrls = List<String>.from(json["episode"]);
    List<String> episodeNumbers = episodeUrls.map((url) {
      // Extract the number from URL like "https://rickandmortyapi.com/api/episode/1"
      return url.split('/').last;
    }).toList();

    return Character(
      charId: json["id"],
      name: json["name"],
      status: json["status"],
      species: json["species"],
      gender: json["gender"],
      image: json["image"],
      episode: episodeNumbers,
      location: Location.fromJson(json["location"]),
    );
  }
}
