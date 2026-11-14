import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/notification_permission_service.dart';

class NotificationSetupScreen extends StatefulWidget {
  const NotificationSetupScreen({super.key, required this.onContinue});

  final VoidCallback onContinue;

  @override
  State<NotificationSetupScreen> createState() =>
      _NotificationSetupScreenState();
}

class _NotificationSetupScreenState extends State<NotificationSetupScreen>
    with WidgetsBindingObserver {
  bool _listenerEnabled = false;
  bool _alertsEnabled = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshPermissions();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshPermissions();
    }
  }

  Future<void> _refreshPermissions() async {
    try {
      final listener =
          await NotificationPermissionService.hasNotificationAccess();

      final alerts = await NotificationPermissionService.areAlertsEnabled();

      if (!mounted) return;

      setState(() {
        _listenerEnabled = listener;
        _alertsEnabled = alerts;
        _loading = false;
      });
    } on PlatformException catch (error) {
      if (!mounted) return;

      setState(() => _loading = false);

      _showMessage(error.message ?? 'Could not check permissions.');
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
      _showMessage('Android permissions unavailable.');
    }
  }

  Future<void> _openAccessSettings() async {
    try {
      await NotificationPermissionService.openNotificationAccessSettings();
    } on PlatformException catch (error) {
      if (!mounted) return;
      _showMessage(error.message ?? 'Could not open settings.');
    }
  }

  Future<void> _requestAlerts() async {
    try {
      await NotificationPermissionService.requestAlertPermission();
      await _refreshPermissions();
    } on PlatformException catch (error) {
      if (!mounted) return;
      _showMessage(error.message ?? 'Permission request failed.');
    }
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Notification protection')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Icon(
              Icons.notifications_active_outlined,
              size: 68,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              'Stay informed. Stay safe.',
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            const Text(
              'Drusti AI can examine readable notifications '
              'from your selected SMS app after you grant '
              'Android notification access.\n\n'
              'It does not read your entire SMS inbox or '
              'decrypt messages. Notification previews '
              'may be hidden or unavailable.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),

            _PermissionTile(
              title: 'SMS notification access',
              enabled: _listenerEnabled,
              description:
                  'Required to observe eligible incoming '
                  'SMS notifications.',
            ),
            const SizedBox(height: 10),

            OutlinedButton.icon(
              onPressed: _loading ? null : _openAccessSettings,
              icon: const Icon(Icons.settings_outlined),
              label: const Text('Open notification access settings'),
            ),

            const SizedBox(height: 20),

            _PermissionTile(
              title: 'Drusti AI warning alerts',
              enabled: _alertsEnabled,
              description:
                  'Required to display Android warning '
                  'notifications when supported.',
            ),
            const SizedBox(height: 10),

            OutlinedButton.icon(
              onPressed: _loading ? null : _requestAlerts,
              icon: const Icon(Icons.notifications_outlined),
              label: const Text('Allow warning notifications'),
            ),

            const SizedBox(height: 12),

            TextButton.icon(
              onPressed: _loading ? null : _refreshPermissions,
              icon: const Icon(Icons.refresh),
              label: const Text('Refresh status'),
            ),

            const SizedBox(height: 24),

            FilledButton(
              onPressed: _loading ? null : widget.onContinue,
              child: const Text('Continue to Drusti AI'),
            ),

            const SizedBox(height: 12),

            const Text(
              'You may continue without enabling these '
              'permissions. Manual checks will remain '
              'available. You can revoke notification '
              'access from Android Settings.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _PermissionTile extends StatelessWidget {
  const _PermissionTile({
    required this.title,
    required this.description,
    required this.enabled,
  });

  final String title;
  final String description;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(
          enabled ? Icons.check_circle_outline : Icons.info_outline,
        ),
        title: Text(title),
        subtitle: Text(description),
        trailing: Text(
          enabled ? 'Enabled' : 'Not enabled',
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ),
    );
  }
}
