import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../core/constants/app_constants.dart';
import 'settings_controller.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: Obx(
          () => ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: SwitchListTile(
                  value: controller.isDarkMode.value,
                  onChanged: controller.setDarkMode,
                  title: const Text('Dark mode'),
                  secondary: const Icon(Icons.dark_mode_rounded),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Language preferences',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        initialValue: controller.sourceLanguage.value,
                        decoration: const InputDecoration(
                          labelText: 'Default source language',
                        ),
                        items: controller.languages
                            .map(
                              (language) => DropdownMenuItem(
                                value: language,
                                child: Text(language),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) controller.setSource(value);
                        },
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: controller.targetLanguage.value,
                        decoration: const InputDecoration(
                          labelText: 'Default target language',
                        ),
                        items: controller.languages
                            .map(
                              (language) => DropdownMenuItem(
                                value: language,
                                child: Text(language),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) controller.setTarget(value);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.delete_sweep_rounded),
                      title: const Text('Clear history'),
                      onTap: controller.clearHistory,
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.workspace_premium_rounded),
                      title: const Text('Premium'),
                      subtitle: const Text('Unlock AI Pro placeholder'),
                      onTap: () => Get.toNamed(AppRoutes.premium),
                    ),
                    const Divider(height: 1),
                    const ListTile(
                      leading: Icon(Icons.info_outline_rounded),
                      title: Text('About app'),
                      subtitle: Text(
                        '${AppConstants.appName} helps you translate smarter and speak locally.',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
