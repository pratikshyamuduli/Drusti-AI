import 'package:flutter/services.dart';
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
              suffixIcon: ClearButton(controller: _subject, enabled: !_loading),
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
              suffixIcon: ClearButton(controller: _sender, enabled: !_loading),
            ),
          ),
        ),
        const SizedBox(height: 12),
        RiseIn(
          delayMs: 160,
          child: Stack(
            children: [
              TextField(
                controller: _body,
                enabled: !_loading,
                minLines: 6,
                maxLines: 10,
                maxLength: 5000,
                decoration: InputDecoration(
                  hintText: context.tr('Paste the email message here'),
                  alignLabelWithHint: true,
                  contentPadding: const EdgeInsets.fromLTRB(16, 16, 48, 16),
                ),
              ),
              Positioned(
                top: 4,
                right: 4,
                child: ClearButton(controller: _body, enabled: !_loading),
              ),
            ],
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

// ------------------------------------------------------------
// SMS tab
// ------------------------------------------------------------

class SmsCheckView extends StatefulWidget {
  const SmsCheckView({super.key, required this.isOdia});

  final bool isOdia;

  @override
  State<SmsCheckView> createState() => _SmsCheckViewState();
}

class _SmsCheckViewState extends State<SmsCheckView> {
  final _text = TextEditingController();

  bool _consent = false;
  bool _loading = false;
  String? _message;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final value = data?.text?.trim();

    if (value == null || value.isEmpty || !mounted) return;

    setState(() {
      _text.text = value.length > 1500 ? value.substring(0, 1500) : value;
      _message = null;
    });
  }

  Future<void> _analyzeSms() async {
    if (_loading) return;

    if (_text.text.trim().isEmpty) {
      setState(() => _message = 'Enter the SMS text first.');
      return;
    }

    if (!_consent) {
      setState(() {
        _message = 'Approve sending this SMS text for analysis first.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _message = null;
    });

    try {
      final result = await DrustiApiService.analyzeSms(text: _text.text);

      if (!mounted) return;

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => AnalysisResultScreen(
            result: result,
            sourceLabel: 'Pasted SMS check',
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
            icon: Icons.sms_outlined,
            title: 'Check an SMS',
            subtitle:
                'Paste the SMS you received. We look for scam signs. '
                'Remove OTPs and personal details first.',
          ),
        ),
        const SizedBox(height: 24),
        RiseIn(
          delayMs: 80,
          child: Stack(
            children: [
              TextField(
                controller: _text,
                enabled: !_loading,
                minLines: 6,
                maxLines: 10,
                maxLength: 1500,
                decoration: InputDecoration(
                  hintText: context.tr('Paste the SMS here'),
                  alignLabelWithHint: true,
                  contentPadding: const EdgeInsets.fromLTRB(16, 16, 48, 16),
                ),
              ),
              Positioned(
                top: 4,
                right: 4,
                child: ClearButton(controller: _text, enabled: !_loading),
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: _loading ? null : _paste,
            icon: const Icon(Icons.content_paste, size: 18),
            label: Text(context.tr('Paste')),
          ),
        ),
        const SizedBox(height: 6),
        RiseIn(
          delayMs: 140,
          child: ConsentTile(
            value: _consent,
            onChanged: _loading ? null : (v) => setState(() => _consent = v),
            text:
                'I agree to send this SMS text to the Drusti AI backend '
                'for analysis.',
          ),
        ),
        const SizedBox(height: 18),
        RiseIn(
          delayMs: 200,
          child: AnalyzeButton(
            label: 'Analyze SMS',
            icon: Icons.fact_check_outlined,
            loading: _loading,
            onPressed: _analyzeSms,
          ),
        ),
        if (_message != null) ...[
          const SizedBox(height: 16),
          ErrorBanner(_message!),
        ],
        const SizedBox(height: 22),
        const InfoNote(
          'This checks only the text you paste. '
          'It does not read your messages automatically.',
        ),
      ],
    );
  }
}
