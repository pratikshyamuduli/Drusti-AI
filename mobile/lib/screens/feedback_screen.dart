import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final TextEditingController _details = TextEditingController();

  String _category = 'Incorrect detection';
  bool _confirmed = false;

  static const List<String> _categories = [
    'Incorrect detection',
    'Missed scam',
    'App problem',
    'Suggestion',
  ];

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  Future<void> _prepareEmail() async {
    if (!_confirmed) return;

    final subject = 'Drusti AI feedback: $_category';

    final details = _details.text.trim();

    final body =
        'Feedback category: $_category\n\n'
        'Details:\n'
        '${details.isEmpty ? "Not provided" : details}\n\n'
        'Please remove personal information, OTPs, '
        'passwords and account numbers before sending.\n'
        'No analyzed message is attached automatically.';

    // No recipient is assumed.
    // The user chooses a recipient in the email app.
    final uri = Uri(
      scheme: 'mailto',
      queryParameters: {'subject': subject, 'body': body},
    );

    try {
      final opened = await launchUrl(uri);

      if (!mounted) return;

      if (!opened) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No compatible email app is available.'),
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open an email application.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Report a mistake')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Choose your feedback type.'),

          const SizedBox(height: 12),

          // RadioGroup manages the selected radio value.
          // This replaces the deprecated RadioListTile
          // groupValue and onChanged properties.
          RadioGroup<String>(
            groupValue: _category,
            onChanged: (String? value) {
              if (value == null) return;

              setState(() {
                _category = value;

                // Require confirmation again whenever
                // the feedback category changes.
                _confirmed = false;
              });
            },
            child: Column(
              children: [
                for (final category in _categories)
                  RadioListTile<String>(title: Text(category), value: category),
              ],
            ),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: _details,
            maxLines: 4,
            maxLength: 500,
            decoration: const InputDecoration(
              labelText: 'Optional details',
              hintText:
                  'Describe the issue without '
                  'sharing private information.',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 12),

          CheckboxListTile(
            value: _confirmed,
            onChanged: (value) {
              setState(() {
                _confirmed = value ?? false;
              });
            },
            title: const Text(
              'I reviewed the feedback and agree '
              'to open an email draft.',
            ),
            controlAffinity: ListTileControlAffinity.leading,
          ),

          const SizedBox(height: 16),

          FilledButton.icon(
            onPressed: _confirmed ? _prepareEmail : null,
            icon: const Icon(Icons.mail_outline),
            label: const Text('Prepare feedback email'),
          ),

          const SizedBox(height: 18),

          const Text(
            'This action does not send an email '
            'automatically. Review the draft, '
            'choose the recipient and press Send '
            'in your email application.\n\n'
            'No scanned URL, SMS or email text '
            'is attached automatically.',
          ),
        ],
      ),
    );
  }
}
