import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_theme.dart';
import '../../core/theme/game_radar_background.dart';
import '../../data/models/saved_game_model.dart';
import 'saved_controller.dart';

class SavedView extends GetView<SavedController> {
  const SavedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Game tersimpan',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: GameRadarBackground(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(20, 6, 20, 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.navy,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.navy,
                    child: Icon(Icons.person_outline_rounded),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      controller.email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Logout',
                    onPressed: controller.logout,
                    style: IconButton.styleFrom(foregroundColor: Colors.white),
                    icon: const Icon(Icons.logout_rounded),
                  ),
                ],
              ),
            ),
            Expanded(
              child: StreamBuilder<List<SavedGameModel>>(
                stream: controller.savedGames,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          'Daftar tersimpan gagal dimuat.\n'
                          'Periksa Firestore Rules dan koneksi.\n'
                          '${snapshot.error is FirebaseException ? (snapshot.error! as FirebaseException).message ?? '' : ''}',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final games = snapshot.data!;
                  if (games.isEmpty) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.bookmark_border_rounded,
                              size: 48,
                              color: AppColors.placeholder,
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Belum ada game tersimpan.\nSimpan game dari halaman detail.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: AppColors.muted),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: games.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final game = games[index];
                      return _SavedGameTile(
                        game: game,
                        onDelete: () => controller.removeGame(game.gameId),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SavedGameTile extends StatelessWidget {
  const _SavedGameTile({required this.game, required this.onDelete});

  final SavedGameModel game;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 84,
                height: 74,
                child: Image.network(
                  game.thumbnail,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const ColoredBox(
                    color: AppColors.border,
                    child: Icon(Icons.sports_esports_rounded),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    game.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${game.genre} · ${game.platform}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
                  if (game.note.isNotEmpty) ...[
                    const SizedBox(height: 7),
                    Text(
                      game.note,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ],
              ),
            ),
            IconButton(
              tooltip: 'Hapus dari daftar',
              onPressed: onDelete,
              icon: const Icon(
                Icons.delete_outline_rounded,
                color: AppColors.danger,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
