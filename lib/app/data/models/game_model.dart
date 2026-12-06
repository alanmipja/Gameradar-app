class GameModel {
  const GameModel({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.shortDescription,
    required this.description,
    required this.genre,
    required this.platform,
    required this.publisher,
    required this.developer,
    required this.releaseDate,
    this.gameUrl = '',
    this.minimumSystemRequirements = const {},
  });

  final int id;
  final String title;
  final String thumbnail;
  final String shortDescription;
  final String description;
  final String genre;
  final String platform;
  final String publisher;
  final String developer;
  final String releaseDate;
  final String gameUrl;
  final Map<String, String> minimumSystemRequirements;

  factory GameModel.fromJson(Map<String, dynamic> json) {
    final rawRequirements = json['minimum_system_requirements'];
    final requirements = <String, String>{};
    if (rawRequirements is Map) {
      for (final entry in rawRequirements.entries) {
        if (entry.value != null) {
          requirements[entry.key.toString()] = entry.value.toString();
        }
      }
    }

    return GameModel(
      id: _toInt(json['id']),
      title: _toText(json['title'], fallback: 'Untitled game'),
      thumbnail: _toText(json['thumbnail']),
      shortDescription: _toText(json['short_description']),
      description: _toText(
        json['description'],
        fallback: _toText(json['short_description']),
      ),
      genre: _toText(json['genre'], fallback: 'Uncategorized'),
      platform: _toText(json['platform'], fallback: 'Unknown platform'),
      publisher: _toText(json['publisher'], fallback: 'Unknown publisher'),
      developer: _toText(json['developer'], fallback: 'Unknown developer'),
      releaseDate: _toText(json['release_date'], fallback: 'Unknown'),
      gameUrl: _toText(json['game_url']),
      minimumSystemRequirements: requirements,
    );
  }

  static int _toInt(Object? value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static String _toText(Object? value, {String fallback = ''}) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? fallback : text;
  }
}
