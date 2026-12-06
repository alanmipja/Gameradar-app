class SavedGameModel {
  const SavedGameModel({
    required this.gameId,
    required this.title,
    required this.thumbnail,
    required this.platform,
    required this.genre,
    required this.note,
  });

  final String gameId;
  final String title;
  final String thumbnail;
  final String platform;
  final String genre;
  final String note;

  factory SavedGameModel.fromJson(Map<String, dynamic> json, String id) {
    return SavedGameModel(
      gameId: id,
      title: json['title'] as String? ?? 'Untitled game',
      thumbnail: json['thumbnail'] as String? ?? '',
      platform: json['platform'] as String? ?? 'Unknown platform',
      genre: json['genre'] as String? ?? 'Uncategorized',
      note: json['note'] as String? ?? '',
    );
  }
}
