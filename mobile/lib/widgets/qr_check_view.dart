import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';

import '../screens/analysis_result_screen.dart';
import '../screens/qr_scan_screen.dart';
import '../services/domain_match_session.dart';
import '../services/drusti_api_service.dart';
import '../theme/app_theme.dart';
import 'check_ui.dart';

class QrCheckView extends StatefulWidget {
  const QrCheckView({super.key, required this.isOdia});

  final bool isOdia;

  @override
  State<QrCheckView> createState() => _QrCheckViewState();
}

class _QrCheckViewState extends State<QrCheckView> {
  String? _payload;
  String? _message;

  bool _consent = false;
  bool _loading = false;

  bool get _isWebUrl {
    final value = _payload;

    if (value == null) return false;

    final uri = Uri.tryParse(value);

    return uri != null &&
        uri.hasAuthority &&
        uri.host.isNotEmpty &&
        (uri.scheme == 'http' || uri.scheme == 'https');
  }

  Future<void> _scanQr() async {
    if (_loading) return;

    final value = await Navigator.of(context)
        .push<String>(MaterialPageRoute(builder: (_) => const QrScanScreen()));

    if (!mounted || value == null) return;

    setState(() {
      _payload = value;
      _consent = false;
      _message = null;
    });
  }

  Future<void> _analyzeQr() async {
    if (_loading) return;

    if (!_isWebUrl) {
      setState(() {
        _message =
            'This QR content is not an HTTP/HTTPS website URL. '
            'Website risk cannot be assessed.';
      });
      return;
    }

    if (!_consent) {
      setState(() {
        _message = 'Approve sending this QR URL for analysis first.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _message = null;
    });

    try {
      final result = await DrustiApiService.analyzeUrl(
        url: _payload!,
        source: 'qr',
      );

      if (!mounted) return;

      final matchMessage = DomainMatchSession.instance.recordSuccessfulUrl(
        url: _payload!,
        source: 'qr',
      );

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => AnalysisResultScreen(
            result: result,
            sourceLabel: 'QR URL check',
            isOdia: widget.isOdia,
            domainMatchMessage: matchMessage,
          ),
        ),
      );
    } on DrustiApiException catch (error) {
      if (mounted) setState(() => _message = error.message);
    } catch (_) {
      if (mounted) {
        setState(() {
          _message = 'Unable to assess now. Please try again later.';
        });
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      children: [
        const RiseIn(
          child: CheckHeader(
            icon: Icons.qr_code_scanner,
            title: 'Scan a QR code',
            subtitle:
                'We show what is inside the code first. '
                'No website opens automatically.',
          ),
        ),
        const SizedBox(height: 24),
        RiseIn(
          delayMs: 80,
          child: AnalyzeButton(
            label: _payload == null ? 'Open QR camera' : 'Scan another code',
            icon: Icons.qr_code_scanner,
            loading: false,
            onPressed: _loading ? () {} : _scanQr,
          ),
        ),
        if (_payload != null) ...[
          const SizedBox(height: 24),
          RiseIn(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: p.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: p.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'DECODED CONTENT',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                            color: p.secondaryText,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: p.secondaryButton,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          _isWebUrl ? 'Website URL' : 'Not a website',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: p.onSecondaryButton,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SelectableText(
                    _payload!,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.35,
                      color: p.heading,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_isWebUrl) ...[
            const SizedBox(height: 14),
            ConsentTile(
              value: _consent,
              onChanged: _loading ? null : (v) => setState(() => _consent = v),
              text:
                  'I agree to send this QR URL to the backend '
                  'for analysis.',
            ),
            const SizedBox(height: 18),
            AnalyzeButton(
              label: 'Analyze QR URL',
              icon: Icons.shield_outlined,
              loading: _loading,
              onPressed: _analyzeQr,
            ),
          ] else ...[
            const SizedBox(height: 14),
            const InfoNote(
              'This content is not a web address, so it is not assessed '
              'as a website.',
            ),
          ],
        ],
        if (_message != null) ...[
          const SizedBox(height: 16),
          ErrorBanner(_message!),
        ],
      ],
    );
  }
}
