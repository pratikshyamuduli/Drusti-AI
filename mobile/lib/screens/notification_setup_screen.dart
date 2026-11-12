import 'package:flutter/material.dart';

class NotificationSetupScreen extends StatelessWidget {
  const NotificationSetupScreen({super.key, required this.onContinue});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Get started')),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.notifications_active_outlined,
                    size: 76,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Stay informed. Stay safe.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Drusti AI is being designed to help '
                    'you identify suspicious messages and links.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Automatic notification monitoring '
                    'is not enabled yet. We will explain '
                    'what information is accessed and request '
                    'your permission before activating it.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 36),
                  FilledButton(
                    onPressed: onContinue,
                    child: const Text('Continue to Drusti AI'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
