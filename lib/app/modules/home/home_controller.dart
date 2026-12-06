import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../data/models/game_model.dart';
import '../../data/repository/game_repository.dart';

class HomeController extends GetxController {
  HomeController(this._repository);

  final GameRepository _repository;
  final games = <GameModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = RxnString();
  final searchQuery = ''.obs;
  final selectedCategory = 'All'.obs;
  final selectedPlatform = 'All'.obs;

  List<String> get categories {
    final values = games.map((game) => game.genre).toSet().toList()..sort();
    return ['All', ...values];
  }

  List<GameModel> get visibleGames {
    final query = searchQuery.value.trim().toLowerCase();
    return games
        .where((game) {
          final matchesQuery =
              query.isEmpty ||
              game.title.toLowerCase().contains(query) ||
              game.shortDescription.toLowerCase().contains(query);
          final matchesCategory =
              selectedCategory.value == 'All' ||
              game.genre == selectedCategory.value;
          final matchesPlatform =
              selectedPlatform.value == 'All' ||
              game.platform.toLowerCase().contains(
                selectedPlatform.value.toLowerCase(),
              );
          return matchesQuery && matchesCategory && matchesPlatform;
        })
        .toList(growable: false);
  }

  @override
  void onInit() {
    super.onInit();
    loadGames();
  }

  Future<void> loadGames() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      games.assignAll(await _repository.getGames());
    } catch (error, stackTrace) {
      debugPrint('Game catalog load failed: $error\n$stackTrace');
      errorMessage.value = error.toString();
      games.clear();
    } finally {
      isLoading.value = false;
    }
  }
}
