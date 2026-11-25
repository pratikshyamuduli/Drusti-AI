import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../screens/analysis_result_screen.dart';
import '../services/domain_match_session.dart';
import '../services/drusti_api_service.dart';
import 'check_ui.dart';

class LinkCheckView extends StatefulWidget {
  const LinkCheckView({super.key, required this.isOdia});

  final bool isOdia;

  @override
  State<LinkCheckView> createState() => _LinkCheckViewState();
}

class _LinkCheckViewState extends State<LinkCheckView> {
  final _controller = TextEditingController();

  bool _consent = false;
  bool _loading = false;
  String? _message;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();

    if (text == null || text.isEmpty || !mounted) return;

    setState(() {
      _controller.text = text.length > 2048 ? text.substring(0, 2048) : text;
      _message = null;
    });
  }

  Future<void> _analyzeLink() async {
    if (_loading) return;

    final value = _controller.text.trim();
    final uri = Uri.tryParse(value);

    if (value.isEmpty ||
        value.length > 2048 ||
        uri == null ||
        !uri.hasAuthority ||
        uri.host.isEmpty ||
        (uri.scheme != 'http' && uri.scheme != 'https')) {
      setState(() {
        _message = 'Enter a valid http:// or https:// URL.';
      });
      return;
    }

    if (!_consent) {
      setState(() {
        _message = 'Approve sending this URL for online analysis first.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _message = null;
    });

    try {
      final result = await DrustiApiService.analyzeUrl(
        url: value,
        source: 'manual',
      );

      if (!mounted) return;

      final matchMessage = DomainMatchSession.instance.recordSuccessfulUrl(
        url: value,
        source: 'manual',
      );

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => AnalysisResultScreen(
            result: result,
            sourceLabel: 'Manual URL check',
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
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      children: [
        const RiseIn(
          child: CheckHeader(
            icon: Icons.link,
            title: 'Check a link',
            subtitle:
                'Paste a website address. We check it for warning '
                'signs without opening the site.',
          ),
        ),
        const SizedBox(height: 24),
        RiseIn(
          delayMs: 80,
          child: TextField(
            controller: _controller,
            maxLength: 2048,
            keyboardType: TextInputType.url,
            enabled: !_loading,
            decoration: InputDecoration(
              hintText: 'https://example.com',
              counterText: '',
              prefixIcon: const Icon(Icons.link),
              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClearButton(
                    controller: _controller,
                    enabled: !_loading,
                    onCleared: () => setState(() => _message = null),
                  ),
                  IconButton(
                    tooltip: 'Paste',
                    icon: const Icon(Icons.content_paste),
                    onPressed: _loading ? null : _paste,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        RiseIn(
          delayMs: 140,
          child: ConsentTile(
            value: _consent,
            onChanged: _loading ? null : (v) => setState(() => _consent = v),
            text:
                'I agree to send this URL to the Drusti AI backend '
                'for analysis.',
          ),
        ),
        const SizedBox(height: 18),
        RiseIn(
          delayMs: 200,
          child: AnalyzeButton(
            label: 'Analyze URL',
            icon: Icons.fact_check_outlined,
            loading: _loading,
            onPressed: _analyzeLink,
          ),
        ),
        if (_message != null) ...[
          const SizedBox(height: 16),
          ErrorBanner(_message!),
        ],
        const SizedBox(height: 22),
        const InfoNote(
          'A low-risk result is not a guarantee that a website is safe.',
        ),
      ],
    );
  }
}
