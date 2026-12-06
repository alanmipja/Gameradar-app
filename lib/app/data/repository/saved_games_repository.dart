import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/game_model.dart';
import '../models/saved_game_model.dart';

class SavedGamesRepository {
  CollectionReference<Map<String, dynamic>> _collection(String uid) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('saved_games');
  }

  Stream<List<SavedGameModel>> watchSavedGames(String uid) {
    return _collection(uid)
        .orderBy('savedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => SavedGameModel.fromJson(doc.data(), doc.id))
              .toList(growable: false),
        );
  }

  Future<void> saveGame({
    required String uid,
    required GameModel game,
    required String note,
  }) {
    return _collection(uid).doc(game.id.toString()).set({
      'gameId': game.id,
      'title': game.title,
      'thumbnail': game.thumbnail,
      'platform': game.platform,
      'genre': game.genre,
      'note': note.trim(),
      'savedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeGame({required String uid, required String gameId}) {
    return _collection(uid).doc(gameId).delete();
  }
}
