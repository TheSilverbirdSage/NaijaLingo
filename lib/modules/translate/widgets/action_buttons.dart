import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({
    super.key,
    required this.onCopy,
    required this.onFavorite,
    required this.onShare,
    required this.onSpeak,
    required this.isFavorite,
    required this.isSpeaking,
  });

  final VoidCallback onCopy;
  final VoidCallback onFavorite;
  final VoidCallback onShare;
  final VoidCallback onSpeak;
  final bool isFavorite;
  final bool isSpeaking;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _IconAction(
          icon: isSpeaking ? Icons.stop_rounded : Icons.volume_up_rounded,
          label: isSpeaking ? 'Stop' : 'Voice',
          onTap: onSpeak,
        ),
        const SizedBox(width: 10),
        _IconAction(icon: Icons.copy_rounded, label: 'Copy', onTap: onCopy),
        const SizedBox(width: 10),
        _IconAction(
          icon: isFavorite
              ? Icons.favorite_rounded
              : Icons.favorite_border_rounded,
          label: 'Favorite',
          onTap: onFavorite,
        ),
      ],
    );
  }
}

class _IconAction extends StatelessWidget {
  const _IconAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 18),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
