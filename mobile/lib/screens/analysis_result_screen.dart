import 'package:flutter/material.dart' hide Text;

import 'safety_hub_screen.dart';
import 'domain_history_preview_screen.dart';

import '../services/drusti_api_service.dart';
import '../l10n/tr_text.dart';

class AnalysisResultScreen extends StatelessWidget {
  const AnalysisResultScreen({
    super.key,
    required this.result,
    required this.sourceLabel,
    required this.isOdia,
    this.domainMatchMessage,
  });

  final DrustiAnalysisResult result;
  final String sourceLabel;
  final bool isOdia;
  final String? domainMatchMessage;

  String _label(String english, String odia) {
    return isOdia ? odia : english;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final riskText = switch (result.riskLevel) {
      'high' => 'High concern',
      'medium' => 'Medium concern',
      'low' => 'Low concern',
      _ => 'Unable to assess',
    };

    final riskIcon = switch (result.riskLevel) {
      'high' => Icons.warning_amber_rounded,
      'medium' => Icons.info_outline,
      'low' => Icons.fact_check_outlined,
      _ => Icons.help_outline,
    };

    final riskColor = result.riskLevel == 'high'
        ? scheme.error
        : scheme.primary;

    Widget section(String title, List<String> items) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              if (items.isEmpty)
                const Text('No additional details provided.')
              else
                for (final item in items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.circle, size: 7),
                        const SizedBox(width: 10),
                        Expanded(child: Text(item)),
                      ],
                    ),
                  ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(_label('Analysis result', 'ବିଶ୍ଳେଷଣ ଫଳାଫଳ'))),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(sourceLabel, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Icon(riskIcon, size: 42, color: riskColor),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            riskText,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          Text(
                            '${context.tr('Possible type')}: ${result.scamType}',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            section(
              _label('Observed reasons', 'ଚିହ୍ନଟ ହୋଇଥିବା କାରଣ'),
              result.reasons,
            ),

            if (domainMatchMessage != null) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Optional local domain matching',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(domainMatchMessage!),
                      const SizedBox(height: 8),
                      const Text(
                        'This is an exact-host observation '
                        'from consented local checks, '
                        'not proof of fraud.',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],

            section(
              _label('Detected signals', 'ଚିହ୍ନଟ ସଙ୍କେତ'),
              result.signals,
            ),
            section(
              _label('Suggested safe actions', 'ସୁରକ୍ଷିତ ପଦକ୍ଷେପ'),
              result.safeActions,
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _label('Limitations', 'ସୀମାବଦ୍ଧତା'),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(result.limitations),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Risk labels indicate observed concerns, not proof '
              'of fraud or a guarantee of safety. '
              'Verify independently before paying or sharing OTPs.',
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Done'),
            ),
            const SizedBox(height: 14),
            Center(
              child: TextButton(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  minimumSize: const Size(0, 36),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const DomainHistoryPreviewScreen(),
                    ),
                  );
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.history_outlined, size: 20),
                    SizedBox(width: 8),
                    Flexible(child: Text('Temporary domain matching')),
                    SizedBox(width: 4),
                    Icon(Icons.chevron_right_rounded, size: 22),
                  ],
                ),
              ),
            ),
            Center(
              child: TextButton(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  minimumSize: const Size(0, 36),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const SafetyHubScreen(),
                    ),
                  );
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.verified_user_outlined, size: 20),
                    SizedBox(width: 8),
                    Flexible(child: Text('Verify through official sources')),
                    SizedBox(width: 4),
                    Icon(Icons.chevron_right_rounded, size: 22),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
