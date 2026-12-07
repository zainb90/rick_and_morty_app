class Character {
  final int charId;
  final String name;
  final String status;
  final String species;
  final String type;
  final String gender;
  final Map<String, dynamic> origin;
  final Map<String, dynamic> location;
  final String image;
  final List<String> episodes;
  Character.fromJson(Map<String, dynamic> json)
    : charId = json['id'],
      name = json['name'],
      status = json['status'],
      species = json['species'],
      type = json['type'],
      gender = json['gender'],
      origin = json['origin'],
      location = json['location'],
      image = json['image'],
      episodes = List<String>.from(json['episode']);

  List<int> get episodsId {
    return episodes
        .map((url) => int.parse(Uri.parse(url).pathSegments.last))
        .toList();
  }
}
