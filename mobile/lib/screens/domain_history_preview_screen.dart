import 'package:flutter/material.dart';

/// November 15 UI prototype only.
///
/// This screen uses in-memory synthetic example domains.
/// It does not read SMS, QR or email data.
/// It does not persist history or store fingerprints.
class DomainHistoryPreviewScreen extends StatefulWidget {
  const DomainHistoryPreviewScreen({super.key});

  @override
  State<DomainHistoryPreviewScreen> createState() =>
      _DomainHistoryPreviewScreenState();
}

class _DomainHistoryPreviewScreenState
    extends State<DomainHistoryPreviewScreen> {
  bool _consentEnabled = false;

  final List<String> _exampleHosts = <String>[];

  void _addExampleHost() {
    if (!_consentEnabled) {
      _showMessage('Enable the preview first.');
      return;
    }

    const exampleHost = 'example.com';

    setState(() {
      if (!_exampleHosts.contains(exampleHost)) {
        _exampleHosts.add(exampleHost);
      }
    });

    _showMessage('Synthetic example added for this session.');
  }

  void _clearHistory() {
    setState(() {
      _exampleHosts.clear();
    });

    _showMessage('Preview history cleared.');
  }

  void _setConsent(bool enabled) {
    setState(() {
      _consentEnabled = enabled;

      if (!enabled) {
        _exampleHosts.clear();
      }
    });

    if (!enabled) {
      _showMessage('Preview disabled and session data cleared.');
    }
  }

  void _showMessage(String text) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Domain matching preview')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Prototype only',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'This is a November 15 design preview. '
                    'It uses synthetic example domains in memory. '
                    'It does not save real scans, access SMS, '
                    'or create cryptographic fingerprints.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Enable domain history preview'),
            subtitle: const Text(
              'Optional. Off by default. '
              'Turning off clears the example session data.',
            ),
            value: _consentEnabled,
            onChanged: _setConsent,
          ),
          const SizedBox(height: 20),
          Text(
            'Previously analyzed domains (example)',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          if (!_consentEnabled)
            const Text('Preview is disabled. No example history is retained.')
          else if (_exampleHosts.isEmpty)
            const Text('No example domains in this session.')
          else
            ..._exampleHosts.map(
              (host) => Card(
                child: ListTile(
                  leading: const Icon(Icons.language),
                  title: Text(host),
                  subtitle: const Text('Synthetic example only'),
                ),
              ),
            ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _consentEnabled ? _addExampleHost : null,
            icon: const Icon(Icons.add),
            label: const Text('Add synthetic example'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _exampleHosts.isNotEmpty ? _clearHistory : null,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Clear preview history'),
          ),
          const SizedBox(height: 24),
          const Text(
            'Privacy note: This prototype stores examples '
            'only in widget memory. Closing the screen '
            'discards the list. Actual consented domain '
            'matching and secure fingerprint storage '
            'require separate implementation and review.',
          ),
        ],
      ),
    );
  }
}
