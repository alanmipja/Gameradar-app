import 'package:dio/dio.dart';

import '../models/game_model.dart';
import '../remote/game_remote_datasource.dart';

class GameRepository {
  GameRepository(this._remoteDataSource);

  final GameRemoteDataSource _remoteDataSource;

  Future<List<GameModel>> getGames() async {
    try {
      return await _remoteDataSource.getGames();
    } on DioException catch (error) {
      throw GameRepositoryException(GameRemoteDataSource.errorMessage(error));
    }
  }

  Future<GameModel> getGame(int id) async {
    try {
      return await _remoteDataSource.getGame(id);
    } on DioException catch (error) {
      throw GameRepositoryException(GameRemoteDataSource.errorMessage(error));
    }
  }
}

class GameRepositoryException implements Exception {
  const GameRepositoryException(this.message);

  final String message;

  @override
  String toString() => message;
}
