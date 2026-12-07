class Episode {
  final int episodeId;
  final String episodeName;
  final String episodeDate;
  final String episodeHexl;
  final List<String> episodeCharacters;
  final String episodeUrl;

  Episode.fromJson(Map<String, dynamic> json)
    : episodeId = json["id"],
      episodeName = json["name"],
      episodeDate = json["air_date"],
      episodeHexl = json["episode"],
      episodeCharacters = List<String>.from(json["characters"]),
      episodeUrl = json["url"];
}
