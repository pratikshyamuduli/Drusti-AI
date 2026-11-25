import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';
import '../services/domain_match_session.dart';
import '../widgets/check_ui.dart';
import '../theme/app_theme.dart';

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

  void _showInfo(String host, List<String> sources) {
    final matched = sources.length >= 2;

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(host),
        content: Text(
          '${matched ? context.tr('Seen in more than one kind of check. This is only a hint, not proof of a scam.') : context.tr('Seen only once so far. A match appears when the same host shows up in a second kind of check.')}'
          '\n\n${context.tr('Observed in')}: ${sources.join(", ")}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(context.tr('OK')),
          ),
        ],
      ),
    );
  }

  Widget _noteBox() {
    const amber = Color(0xFFF59E0B);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: amber.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: amber.withValues(alpha: 0.55)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_rounded, color: amber, size: 26),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Only hostnames are kept, in app memory, while the app '
                  'is running. No messages or full URLs are stored.',
                ),
                SizedBox(height: 8),
                Text(
                  'A matching hostname is only a hint, not proof of a scam.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final history = _session.history;

    return SubPage(
      icon: Icons.history_outlined,
      title: 'Domain matching',
      subtitle: 'Spot the same website across your link and QR checks.',
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Enable temporary domain matching',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
                Switch(
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  value: _session.consentEnabled,
                  onChanged: _session.setConsent,
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              'Off by default. Turning it off deletes the history.',
              style: TextStyle(
                fontSize: 13,
                height: 1.3,
                color: AppPalette.of(context).secondaryText,
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: LabeledSection(
            title: 'Previously analyzed hostnames',
            child: !_session.consentEnabled
                ? const InfoNote('Matching is off. No history is kept.')
                : history.isEmpty
                ? const InfoNote(
                    'No hostnames yet. Check a link or QR code to begin.',
                  )
                : TileGroup(
                    children: [
                      for (final entry in history.entries)
                        ActionTile(
                          icon: Icons.language,
                          title: entry.key,
                          subtitle:
                              '${context.tr('Observed in')}: ${entry.value.join(", ")}',
                          trailing: entry.value.length >= 2
                              ? Icons.check_circle_outline
                              : Icons.info_outline,
                          onTap: () => _showInfo(entry.key, entry.value),
                        ),
                    ],
                  ),
          ),
        ),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: history.isEmpty ? null : _session.clearHistory,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Clear matching history'),
          ),
        ),
        _noteBox(),
      ],
    );
  }
}
