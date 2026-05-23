import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/widgets/glass_bottom_nav.dart';
import 'favorites_controller.dart';
import 'widgets/favorite_tile.dart';

class FavoritesScreen extends GetView<FavoritesController> {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(title: const Text('Favorites')),
      body: Obx(() {
        if (controller.favorites.isEmpty) {
          return const Center(
            child: Text('Favorite translations will appear here.'),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 104),
          itemCount: controller.favorites.length,
          separatorBuilder: (context, index) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final item = controller.favorites[index];
            return FavoriteTile(
              item: item,
              onRemove: () => controller.remove(item),
            );
          },
        );
      }),
      bottomNavigationBar: const GlassBottomNav(currentIndex: 2),
    );
  }
}
