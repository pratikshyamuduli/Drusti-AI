import 'package:flutter/material.dart';

import '../services/domain_match_session.dart';

class DomainHistoryPreviewScreen extends StatefulWidget {
  const DomainHistoryPreviewScreen({super.key});

  @override
  State<DomainHistoryPreviewScreen> createState() =>
      _DomainHistoryPreviewScreenState();
}

class _DomainHistoryPreviewScreenState
    extends State<DomainHistoryPreviewScreen> {
  final DomainMatchSession _session = DomainMatchSession.instance;

  @override
  void initState() {
    super.initState();
    _session.addListener(_refresh);
  }

  @override
  void dispose() {
    _session.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final history = _session.history;

    return Scaffold(
      appBar: AppBar(title: const Text('Domain matching')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Temporary local matching preview\n\n'
                'With your permission, successful manual '
                'URL and QR URL checks can be compared '
                'using their exact hostname.\n\n'
                'Only hostnames and source labels are held '
                'in app memory. No raw messages, full URLs, '
                'SMS history or cryptographic fingerprints '
                'are stored here.\n\n'
                'This feature does not read SMS '
                'notifications or prove a scam campaign.',
              ),
            ),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Enable temporary domain matching'),
            subtitle: const Text(
              'Off by default. Turning this off '
              'deletes the current matching history.',
            ),
            value: _session.consentEnabled,
            onChanged: _session.setConsent,
          ),
          const SizedBox(height: 16),
          Text(
            'Previously analyzed hostnames',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          if (!_session.consentEnabled)
            const Text(
              'Matching is disabled. '
              'No history is retained.',
            )
          else if (history.isEmpty)
            const Text(
              'No analyzed hostnames stored yet. '
              'Analyze a manual URL or QR URL to begin.',
            )
          else
            for (final entry in history.entries)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.language),
                  title: Text(entry.key),
                  subtitle: Text('Observed in: ${entry.value.join(", ")}'),
                  trailing: entry.value.length >= 2
                      ? const Icon(Icons.check_circle_outline)
                      : const Icon(Icons.info_outline),
                ),
              ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: history.isEmpty ? null : _session.clearHistory,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Clear matching history'),
          ),
          const SizedBox(height: 20),
          const Text(
            'Privacy limitation:\n'
            'This temporary history lasts only while '
            'the app process is running. It can be '
            'cleared here or by disabling consent.\n\n'
            'A matching hostname is only an observed '
            'correlation, not evidence that two '
            'messages belong to a fraud campaign.\n\n'
            'Secure HMAC-SHA-256 fingerprint storage '
            'is not implemented.',
          ),
        ],
      ),
    );
  }
}
