import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/theme/app_text_styles.dart';
import 'premium_controller.dart';
import 'widgets/premium_card.dart';

class PremiumScreen extends GetView<PremiumController> {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Premium')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(26),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.secondary,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.workspace_premium_rounded,
                    color: Colors.white,
                    size: 42,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Unlock AI Pro',
                    style: AppTextStyles.display.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'More power for people translating all day.',
                    style: AppTextStyles.subtitle.copyWith(
                      color: Colors.white.withValues(alpha: .88),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const PremiumCard(
              icon: Icons.all_inclusive_rounded,
              title: 'Unlimited translations',
              subtitle: 'Translate without daily limits.',
            ),
            const PremiumCard(
              icon: Icons.mic_rounded,
              title: 'Natural Nigerian voice playback',
              subtitle:
                  'Hear translations with a more local, expressive voice experience.',
            ),
            const PremiumCard(
              icon: Icons.flash_on_rounded,
              title: 'Faster AI responses',
              subtitle: 'Priority AI processing placeholder.',
            ),
            const PremiumCard(
              icon: Icons.verified_rounded,
              title: 'Better AI accuracy',
              subtitle: 'Advanced model routing placeholder.',
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Get.back(),
              child: const Text('Coming soon'),
            ),
          ],
        ),
      ),
    );
  }
}
