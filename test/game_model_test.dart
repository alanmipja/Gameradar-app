import 'package:flutter_test/flutter_test.dart';
import 'package:gameradar_app/app/data/models/game_model.dart';

void main() {
  test(
    'parses FreeToGame game data and keeps missing optional values safe',
    () {
      final game = GameModel.fromJson({
        'id': 42,
        'title': 'Example Arena',
        'genre': 'Shooter',
        'platform': 'PC (Windows)',
        'minimum_system_requirements': {'os': 'Windows 10', 'memory': null},
      });

      expect(game.id, 42);
      expect(game.title, 'Example Arena');
      expect(game.genre, 'Shooter');
      expect(game.platform, 'PC (Windows)');
      expect(game.description, '');
      expect(game.minimumSystemRequirements, {'os': 'Windows 10'});
    },
  );
}
