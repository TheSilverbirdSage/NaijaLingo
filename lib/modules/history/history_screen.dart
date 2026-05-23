import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/widgets/glass_bottom_nav.dart';
import 'history_controller.dart';
import 'widgets/history_tile.dart';

class HistoryScreen extends GetView<HistoryController> {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        title: const Text('History'),
        actions: [
          TextButton(
            onPressed: controller.clearAll,
            child: const Text('Clear all'),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                onChanged: (value) => controller.query.value = value,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search_rounded),
                  hintText: 'Search translations',
                ),
              ),
            ),
            Expanded(
              child: Obx(() {
                final items = controller.filtered;
                if (items.isEmpty) {
                  return const Center(
                    child: Text('No translations saved yet.'),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 104),
                  itemCount: items.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 4),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return HistoryTile(
                      item: item,
                      onDelete: () => controller.delete(item.id),
                      onFavorite: () => controller.toggleFavorite(item),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const GlassBottomNav(currentIndex: 1),
    );
  }
}
