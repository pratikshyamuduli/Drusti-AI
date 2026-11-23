import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';

import '../screens/analysis_result_screen.dart';
import '../services/drusti_api_service.dart';
import 'check_ui.dart';

class EmailCheckView extends StatefulWidget {
  const EmailCheckView({super.key, required this.isOdia});

  final bool isOdia;

  @override
  State<EmailCheckView> createState() => _EmailCheckViewState();
}

class _EmailCheckViewState extends State<EmailCheckView> {
  final _subject = TextEditingController();
  final _sender = TextEditingController();
  final _body = TextEditingController();

  bool _consent = false;
  bool _loading = false;
  String? _message;

  @override
  void dispose() {
    _subject.dispose();
    _sender.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _analyzeEmail() async {
    if (_loading) return;

    if (_body.text.trim().isEmpty) {
      setState(() => _message = 'Enter some email text first.');
      return;
    }

    if (!_consent) {
      setState(() {
        _message = 'Approve sending this email text for analysis first.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _message = null;
    });

    try {
      final result = await DrustiApiService.analyzeEmail(
        subject: _subject.text,
        sender: _sender.text,
        body: _body.text,
      );

      if (!mounted) return;

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => AnalysisResultScreen(
            result: result,
            sourceLabel: 'Pasted email check',
            isOdia: widget.isOdia,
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
            icon: Icons.mail_outline,
            title: 'Check an email',
            subtitle:
                'Paste the message. Remove passwords, OTPs and '
                'personal details first.',
          ),
        ),
        const SizedBox(height: 24),
        RiseIn(
          delayMs: 80,
          child: TextField(
            controller: _subject,
            enabled: !_loading,
            maxLength: 300,
            decoration: InputDecoration(
              hintText: context.tr('Subject (optional)'),
              counterText: '',
              prefixIcon: const Icon(Icons.subject),
            ),
          ),
        ),
        const SizedBox(height: 12),
        RiseIn(
          delayMs: 120,
          child: TextField(
            controller: _sender,
            enabled: !_loading,
            maxLength: 320,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hintText: context.tr('Claimed sender (optional)'),
              counterText: '',
              prefixIcon: const Icon(Icons.person_outline),
            ),
          ),
        ),
        const SizedBox(height: 12),
        RiseIn(
          delayMs: 160,
          child: TextField(
            controller: _body,
            enabled: !_loading,
            minLines: 6,
            maxLines: 10,
            maxLength: 5000,
            decoration: InputDecoration(
              hintText: context.tr('Paste the email message here'),
              alignLabelWithHint: true,
            ),
          ),
        ),
        const SizedBox(height: 14),
        RiseIn(
          delayMs: 200,
          child: ConsentTile(
            value: _consent,
            onChanged: _loading ? null : (v) => setState(() => _consent = v),
            text:
                'I agree to send this email content to the Drusti AI '
                'backend for analysis.',
          ),
        ),
        const SizedBox(height: 18),
        RiseIn(
          delayMs: 240,
          child: AnalyzeButton(
            label: 'Analyze email',
            icon: Icons.mark_email_read_outlined,
            loading: _loading,
            onPressed: _analyzeEmail,
          ),
        ),
        if (_message != null) ...[
          const SizedBox(height: 16),
          ErrorBanner(_message!),
        ],
        const SizedBox(height: 22),
        const InfoNote(
          'A sender address alone does not prove who sent a message.',
        ),
      ],
    );
  }
}
