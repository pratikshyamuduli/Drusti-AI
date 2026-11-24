import 'package:flutter/material.dart' hide Text;
import 'package:url_launcher/url_launcher.dart';

import '../l10n/tr_text.dart';
import '../services/drusti_api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/check_ui.dart';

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

  Future<void> _callHelpline() async {
    try {
      final opened = await launchUrl(Uri.parse('tel:1930'));

      if (!opened && mounted) {
        _showMessage('Could not open the phone app.');
      }
    } catch (_) {
      if (mounted) {
        _showMessage('Could not open the phone app.');
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return SubPage(
      icon: Icons.verified_user_outlined,
      title: 'Safety and verification',
      subtitle:
          'Never trust a number or link from a message. '
          'Use official channels.',
      children: [
        LabeledSection(
          title: 'Official websites',
          child: FutureBuilder<List<OfficialService>>(
            future: _directory,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(20),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final services = snapshot.data ?? [];

              if (snapshot.hasError || services.isEmpty) {
                return SoftCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Official directory unavailable.',
                        style: TextStyle(color: p.heading),
                      ),
                      TextButton.icon(
                        onPressed: _reload,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry directory'),
                      ),
                    ],
                  ),
                );
              }

              return TileGroup(
                children: [
                  for (final service in services)
                    ActionTile(
                      icon: Icons.account_balance_outlined,
                      title: service.name,
                      subtitle:
                          Uri.tryParse(service.officialUrl)?.host ??
                          service.officialUrl,
                      trailing: Icons.open_in_new,
                      onTap: () => _openOfficialUrl(service.officialUrl),
                    ),
                ],
              );
            },
          ),
        ),
        LabeledSection(
          title: 'Report fraud',
          child: TileGroup(
            children: [
              ActionTile(
                icon: Icons.shield_outlined,
                title: 'Sanchar Saathi / Chakshu',
                subtitle: 'sancharsaathi.gov.in',
                trailing: Icons.open_in_new,
                onTap: () => _openOfficialUrl('https://sancharsaathi.gov.in/'),
              ),
              ActionTile(
                icon: Icons.call_outlined,
                title: 'Helpline 1930',
                subtitle: 'Urgent financial cyber fraud help in India',
                trailing: Icons.call,
                onTap: _callHelpline,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
