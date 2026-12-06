import 'package:dio/dio.dart';

import '../../core/network/dio_client.dart';
import '../models/game_model.dart';

class GameRemoteDataSource {
  GameRemoteDataSource(this._client);

  final DioClient _client;

  Future<List<GameModel>> getGames() async {
    final response = await _client.dio.get<List<dynamic>>('/games');
    final data = response.data;
    if (data == null) {
      throw const FormatException('API tidak mengirim daftar game.');
    }
    return data
        .whereType<Map<String, dynamic>>()
        .map(GameModel.fromJson)
        .toList(growable: false);
  }

  Future<GameModel> getGame(int id) async {
    final response = await _client.dio.get<Map<String, dynamic>>(
      '/game',
      queryParameters: {'id': id},
    );
    final data = response.data;
    if (data == null || data.isEmpty) {
      throw const FormatException('Detail game tidak ditemukan.');
    }
    return GameModel.fromJson(data);
  }

  static String errorMessage(DioException error) {
    if (error.response != null) {
      return 'Server katalog sedang bermasalah (${error.response?.statusCode}).';
    }
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Koneksi terlalu lama. Periksa internet lalu coba lagi.';
      case DioExceptionType.connectionError:
        return 'Tidak dapat terhubung. Periksa koneksi internet kamu.';
      default:
        return 'Katalog game gagal dimuat. Coba lagi sebentar.';
    }
  }
}
