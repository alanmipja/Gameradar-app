import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_theme.dart';
import '../../core/theme/game_radar_background.dart';
import '../../data/models/game_model.dart';
import 'detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameRadarBackground(
        child: Obx(() {
          final game = controller.game.value;
          if (game == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                expandedHeight: 250,
                leading: IconButton(
                  onPressed: Get.back,
                  icon: const Icon(Icons.arrow_back_rounded),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.9),
                    foregroundColor: AppColors.navy,
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Image.network(
                    game.thumbnail,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => const ColoredBox(
                      color: AppColors.border,
                      child: Center(
                        child: Icon(Icons.sports_esports_rounded, size: 60),
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                sliver: SliverList.list(
                  children: [
                    Text(
                      game.title,
                      style: const TextStyle(
                        fontSize: 26,
                        height: 1.15,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _InfoChip(
                          icon: Icons.category_outlined,
                          text: game.genre,
                        ),
                        _InfoChip(
                          icon: Icons.devices_rounded,
                          text: game.platform,
                        ),
                        _InfoChip(
                          icon: Icons.calendar_month_outlined,
                          text: game.releaseDate,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Tentang game',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      game.description.isEmpty
                          ? game.shortDescription
                          : game.description,
                      style: const TextStyle(
                        height: 1.55,
                        color: AppColors.muted,
                      ),
                    ),
                    if (controller.detailError.value != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        'Info tambahan tidak termuat: ${controller.detailError.value}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.warning,
                        ),
                      ),
                    ],
                    const SizedBox(height: 22),
                    _MetadataRow(label: 'Developer', value: game.developer),
                    _MetadataRow(label: 'Publisher', value: game.publisher),
                    if (game.minimumSystemRequirements.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      const Text(
                        'Spesifikasi minimum',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...game.minimumSystemRequirements.entries.map(
                        (entry) => _MetadataRow(
                          label: _label(entry.key),
                          value: entry.value,
                        ),
                      ),
                    ],
                    const SizedBox(height: 22),
                    Obx(
                      () => FilledButton.icon(
                        onPressed: controller.isSaving.value
                            ? null
                            : () => _save(context, game),
                        icon: const Icon(Icons.bookmark_add_outlined),
                        label: Text(
                          controller.isSaving.value
                              ? 'Menyimpan...'
                              : 'Simpan ke daftar',
                        ),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(52),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Future<void> _save(BuildContext context, GameModel game) async {
    if (!controller.requireLogin()) return;
    final noteController = TextEditingController();
    final note = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Simpan game'),
        content: TextField(
          controller: noteController,
          maxLength: 250,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'Catatan pribadi (opsional)',
            alignLabelWithHint: true,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, noteController.text),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    noteController.dispose();
    if (note != null) await controller.saveGame(note);
  }

  String _label(String key) {
    if (key.isEmpty) return key;
    return '${key[0].toUpperCase()}${key.substring(1)}';
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 16, color: AppColors.cyanDark),
      label: Text(text),
      side: BorderSide.none,
      backgroundColor: AppColors.cyanTint,
      labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
    );
  }
}

class _MetadataRow extends StatelessWidget {
  const _MetadataRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 105,
            child: Text(label, style: const TextStyle(color: AppColors.muted)),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
