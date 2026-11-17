import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/drusti_api_service.dart';

class SafetyHubScreen extends StatefulWidget {
  const SafetyHubScreen({super.key});

  @override
  State<SafetyHubScreen> createState() => _SafetyHubScreenState();
}

class _SafetyHubScreenState extends State<SafetyHubScreen> {
  late Future<List<OfficialService>> _directory;

  @override
  void initState() {
    super.initState();
    _directory = DrustiApiService.getOfficialServices();
  }

  void _reload() {
    setState(() {
      _directory = DrustiApiService.getOfficialServices();
    });
  }

  Future<void> _openOfficialUrl(String value) async {
    final uri = Uri.tryParse(value);

    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty) {
      _showMessage('Invalid official website address.');
      return;
    }

    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);

      if (!opened && mounted) {
        _showMessage('Could not open the official website.');
      }
    } catch (_) {
      if (mounted) {
        _showMessage('Could not open the official website.');
      }
    }
  }

  Future<void> _composeFeedback() async {
    // No support email is invented.
    // The user must choose a recipient and approve sending.
    const subject = 'Drusti AI - Feedback';
    const body =
        'Feedback category: \n'
        'Incorrect detection / Missed scam / App problem / Suggestion\n\n'
        'My feedback:\n\n'
        'Please remove any private information before sending.';

    final uri = Uri(
      scheme: 'mailto',
      queryParameters: {'subject': subject, 'body': body},
    );

    try {
      final opened = await launchUrl(uri);

      if (!opened && mounted) {
        _showMessage('No email app is available.');
      }
    } catch (_) {
      if (mounted) {
        _showMessage('Could not open an email app.');
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(title, style: Theme.of(context).textTheme.titleLarge),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Safety and verification')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Verify independently',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'Do not trust a phone number or website just because '
              'it appeared in a message. Use an independently '
              'confirmed official channel.',
            ),
            _sectionTitle('Official verification directory'),
            FutureBuilder<List<OfficialService>>(
              future: _directory,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(20),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (snapshot.hasError) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Official directory unavailable. '
                        'No verification result can be shown.',
                      ),
                      TextButton.icon(
                        onPressed: _reload,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry directory'),
                      ),
                    ],
                  );
                }

                final services = snapshot.data ?? [];

                if (services.isEmpty) {
                  return const Text(
                    'No official services are available '
                    'in the current directory.',
                  );
                }

                return Column(
                  children: [
                    for (final service in services)
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.account_balance_outlined),
                          title: Text(service.name),
                          subtitle: Text(
                            '${service.purpose}\n'
                            '${service.officialUrl}\n'
                            'Checked: ${service.checkedOn}',
                          ),
                          isThreeLine: true,
                          trailing: const Icon(Icons.open_in_new),
                          onTap: () => _openOfficialUrl(service.officialUrl),
                        ),
                      ),
                  ],
                );
              },
            ),
            _sectionTitle('Report suspected fraud'),
            Card(
              child: Column(
                children: [
                  ListTile(
                    title: const Text('National Cyber Crime Portal'),
                    subtitle: const Text('cybercrime.gov.in'),
                    trailing: const Icon(Icons.open_in_new),
                    onTap: () => _openOfficialUrl('https://cybercrime.gov.in/'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    title: const Text('Sanchar Saathi / Chakshu'),
                    subtitle: const Text('sancharsaathi.gov.in'),
                    trailing: const Icon(Icons.open_in_new),
                    onTap: () =>
                        _openOfficialUrl('https://sancharsaathi.gov.in/'),
                  ),
                ],
              ),
            ),
            const Text(
              'For urgent financial cyber fraud assistance '
              'in India, the reporting helpline is 1930.',
            ),
            _sectionTitle('Report a mistake or contact us'),
            const Text(
              'You can report an incorrect warning, a missed scam, '
              'an app problem, or a suggestion. '
              'The email draft opens only when you request it. '
              'Review the draft and choose a recipient yourself. '
              'No message content is automatically attached.',
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: _composeFeedback,
              icon: const Icon(Icons.feedback_outlined),
              label: const Text('Prepare feedback email'),
            ),
            _sectionTitle('Help and user guide'),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  '1. Sign in using a verified Firebase account.\n\n'
                  '2. Grant Android notification access only if '
                  'you want supported SMS-app monitoring.\n\n'
                  '3. Paste a suspicious link into Check a Link.\n\n'
                  '4. Start a QR scan manually and review its content.\n\n'
                  '5. Paste an email subject and body for analysis.\n\n'
                  '6. Read risk reasons and limitations carefully.\n\n'
                  '7. Verify claims through independent official '
                  'channels. Do not share OTPs or payment PINs.',
                ),
              ),
            ),
            _sectionTitle('Privacy and permissions'),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Notification access: Drusti AI may examine '
                  'readable notifications from a supported SMS app '
                  'after permission is granted. It does not read '
                  'the complete SMS inbox or decrypt WhatsApp.\n\n'
                  'Camera: Used for QR scanning initiated by you.\n\n'
                  'Online analysis: Submitted text or URLs are sent '
                  'to the authenticated FastAPI backend only after '
                  'you choose the analysis action.\n\n'
                  'Permissions can be revoked in Android Settings.\n\n'
                  'Notification previews may be hidden by Android. '
                  'Full analysis then cannot be guaranteed.',
                ),
              ),
            ),
            _sectionTitle('About Drusti AI'),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Drusti AI — Your digital eyes against fraud.\n\n'
                  'A hackathon MVP focused on understandable '
                  'fraud-warning indicators, independent '
                  'verification and safer digital decisions.\n\n'
                  'Team:\n'
                  'Pratikshya — Flutter and Android\n'
                  'Srusti — Backend and integration\n'
                  'Shakti — SMS/email analysis and localization\n'
                  'Debashree — URL analysis and explainability',
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
