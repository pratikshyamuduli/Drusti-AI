import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/feature_flags.dart';
import '../theme/app_theme.dart';

class NotificationProtectionNote extends StatelessWidget {
  const NotificationProtectionNote({super.key});

  void _showFailure(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Could not open the link.')));
  }

  Future<void> _openGuidance(BuildContext context) async {
    try {
      final opened = await launchUrl(
        Uri.parse(kPlayProtectGuidanceUrl),
        mode: LaunchMode.externalApplication,
      );

      if (!opened && context.mounted) {
        _showFailure(context);
      }
    } catch (_) {
      if (context.mounted) {
        _showFailure(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (kNotificationProtectionEnabled) {
      return const Text(
        'SMS notification monitoring requires Android '
        'notification access and readable message content. '
        'Protected or hidden notifications may not be analyzed.',
      );
    }

    final p = AppPalette.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.notifications_off_outlined, color: p.accent),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'SMS notification protection',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'Automatic SMS warnings are built into the app code but are '
              'not included in this build. They are not yet verified on a '
              'real phone, because Google Messages can hide message text, '
              'and Google Play Protect blocks apps installed outside the '
              'Play Store that ask for notification access.',
            ),
            const SizedBox(height: 8),
            const Text('Link, QR and email checks work without it.'),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => _openGuidance(context),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Why? Play Protect guidance'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
