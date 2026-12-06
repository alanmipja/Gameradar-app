import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../core/theme/game_radar_background.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/game_model.dart';
import '../../routes/app_routes.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: const Row(
          children: [
            Icon(Icons.radar_rounded, color: AppColors.cyan, size: 29),
            SizedBox(width: 9),
            Text(
              'GameRadar',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                letterSpacing: -1,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Game tersimpan',
            onPressed: () => Get.toNamed(Routes.saved),
            icon: const Icon(Icons.bookmark_border_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: GameRadarBackground(
        child: SafeArea(
          top: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Container(
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      colors: [AppColors.navy, AppColors.navySoft],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'GAME RADAR  /  DISCOVERY',
                              style: TextStyle(
                                color: AppColors.cyan,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.2,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Lagi cari game baru?',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 21,
                                height: 1.15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Jelajahi koleksi PC dan browser.',
                              style: TextStyle(
                                color: Color(0xFFCFD8E8),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: AppColors.cyan.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.cyan.withValues(alpha: 0.3),
                          ),
                        ),
                        child: const Icon(
                          Icons.radar_rounded,
                          size: 31,
                          color: AppColors.cyan,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                child: TextField(
                  onChanged: (value) => controller.searchQuery.value = value,
                  textInputAction: TextInputAction.search,
                  decoration: const InputDecoration(
                    hintText: 'Cari judul atau deskripsi game',
                    prefixIcon: Icon(Icons.search_rounded),
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              _filters(),
              Expanded(child: _catalog()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filters() {
    return Obx(() {
      final categories = controller.categories;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = categories[index];
                return ChoiceChip(
                  label: Text(category),
                  selected: controller.selectedCategory.value == category,
                  onSelected: (_) =>
                      controller.selectedCategory.value = category,
                  selectedColor: AppColors.cyanTint,
                  side: BorderSide.none,
                  labelStyle: TextStyle(
                    color: controller.selectedCategory.value == category
                        ? AppColors.cyanDark
                        : AppColors.muted,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 2, 20, 4),
            child: Row(
              children: [
                const Icon(
                  Icons.tune_rounded,
                  size: 17,
                  color: AppColors.navySoft,
                ),
                const SizedBox(width: 7),
                const Text(
                  'Platform',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                ),
                const SizedBox(width: 10),
                DropdownButton<String>(
                  value: controller.selectedPlatform.value,
                  underline: const SizedBox.shrink(),
                  isDense: true,
                  items: const [
                    DropdownMenuItem(value: 'All', child: Text('Semua')),
                    DropdownMenuItem(value: 'PC (Windows)', child: Text('PC')),
                    DropdownMenuItem(value: 'Browser', child: Text('Browser')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      controller.selectedPlatform.value = value;
                    }
                  },
                ),
                const Spacer(),
                if (controller.isLoading.value)
                  const SizedBox(
                    width: 15,
                    height: 15,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                else
                  Text(
                    '${controller.visibleGames.length} game',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget _catalog() {
    return Obx(() {
      if (controller.isLoading.value && controller.games.isEmpty) {
        return _loadingGrid();
      }
      if (controller.errorMessage.value != null && controller.games.isEmpty) {
        return _errorState();
      }
      final games = controller.visibleGames;
      if (games.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.search_off_rounded,
                  size: 44,
                  color: AppColors.placeholder,
                ),
                const SizedBox(height: 10),
                Text(
                  controller.games.isEmpty
                      ? 'Belum ada game untuk ditampilkan.'
                      : 'Game tidak ditemukan. Coba kata kunci lain.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.muted),
                ),
              ],
            ),
          ),
        );
      }
      return LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth > 700 ? 3 : 2;
          return RefreshIndicator(
            onRefresh: controller.loadGames,
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              itemCount: games.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: columns == 2 ? 0.66 : 0.8,
              ),
              itemBuilder: (context, index) => _GameCard(game: games[index]),
            ),
          );
        },
      );
    });
  }

  Widget _loadingGrid() {
    return Shimmer.fromColors(
      baseColor: AppColors.border,
      highlightColor: Colors.white,
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
        itemCount: 6,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.66,
        ),
        itemBuilder: (_, _) => const Card(
          child: Column(
            children: [
              Expanded(child: ColoredBox(color: Colors.white)),
              SizedBox(height: 45),
            ],
          ),
        ),
      ),
    );
  }

  Widget _errorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              size: 48,
              color: AppColors.placeholder,
            ),
            const SizedBox(height: 12),
            Text(
              controller.errorMessage.value!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: controller.loadGames,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Coba lagi'),
            ),
          ],
        ),
      ),
    );
  }
}

class _GameCard extends StatelessWidget {
  const _GameCard({required this.game});

  final GameModel game;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => Get.toNamed(Routes.detail, arguments: game),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1.55,
              child: Image.network(
                game.thumbnail,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const ColoredBox(
                  color: AppColors.border,
                  child: Center(
                    child: Icon(Icons.sports_esports_rounded, size: 36),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(11, 10, 11, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      game.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      game.genre,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 11,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        const Icon(
                          Icons.devices_rounded,
                          size: 13,
                          color: AppColors.cyanDark,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            game.platform,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 10),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
