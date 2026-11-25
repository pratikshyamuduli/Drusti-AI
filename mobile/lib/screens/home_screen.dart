// ignore_for_file: unused_element, unused_field
import 'dart:convert';

import '../services/language_settings.dart';

import '../config/feature_flags.dart';
import '../widgets/floating_nav_bar.dart';
import '../widgets/email_check_view.dart';
import '../widgets/home_dashboard.dart';
import '../widgets/link_check_view.dart';
import '../widgets/qr_check_view.dart';
import '../widgets/settings_view.dart';
import '../widgets/notification_protection_note.dart';
import '../widgets/theme_mode_selector.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../services/drusti_api_service.dart';
import '../services/domain_match_session.dart';
import '../services/google_auth_service.dart';
import '../theme/app_theme.dart';
import 'analysis_result_screen.dart';
import 'qr_scan_screen.dart';
import 'domain_history_preview_screen.dart';
import 'safety_hub_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  bool get _isOdia => LanguageSettings.instance.isOdia;

  static const _titles = [
    'Home',
    'Check a Link',
    'Scan QR',
    'Check Email',
    'Settings',
  ];

  void _openSafety() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const SafetyHubScreen()));
  }

  Widget _withGear(Widget page) {
    // Home already has its own gear; Settings is the gear's destination.
    if (_selectedIndex == 0 || _selectedIndex == 5) return page;

    return Stack(
      children: [
        Positioned.fill(child: page),
        Positioned(
          top: 13,
          right: 20,
          child: IconButton(
            tooltip: 'Settings',
            onPressed: () => setState(() => _selectedIndex = 5),
            icon: Icon(
              Icons.settings_outlined,
              color: AppPalette.of(context).accent,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeDashboard(
        onSafety: _openSafety,
        onOpenTab: (index) => setState(() => _selectedIndex = index),
        onSettings: () => setState(() => _selectedIndex = 5),
      ),
      LinkCheckView(isOdia: _isOdia),
      QrCheckView(isOdia: _isOdia),
      EmailCheckView(isOdia: _isOdia),
      SmsCheckView(isOdia: _isOdia),
      SettingsView(
        isOdia: _isOdia,
        onLanguageChanged: (value) {
          LanguageSettings.instance.setOdia(value);
          setState(() {});
        },
        onSafety: _openSafety,
        onBack: () => setState(() => _selectedIndex = 0),
      ),
    ];

    // True only while the tab screen itself is visible (nothing opened on top).
    final onTop = ModalRoute.of(context)?.isCurrent ?? true;

    return PopScope(
      // Home tab may close the app. Any other tab goes back to Home.
      // Screens opened on top (About, Feedback, Explore features...) are
      // never touched, so they just return to the previous screen.
      canPop: !onTop || _selectedIndex == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
        setState(() => _selectedIndex = 0);
      },
      child: Scaffold(
        body: SafeArea(
          child: _withGear(
            IndexedStack(index: _selectedIndex, children: pages),
          ),
        ),
        bottomNavigationBar: FloatingNavBar(
          selectedIndex: _selectedIndex,
          onSelected: (index) => setState(() => _selectedIndex = index),
        ),
      ),
    );
  }
}

// ============================================================
// HOME TAB
// ============================================================

class _HomeTab extends StatelessWidget {
  const _HomeTab({required this.onSafety});

  final VoidCallback onSafety;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = FirebaseAuth.instance.currentUser;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Welcome to Drusti AI',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(user?.displayName ?? user?.email ?? 'Digital safety starts here.'),
        const SizedBox(height: 24),
        Card(
          color: theme.brightness == Brightness.dark
              ? AppColors.deepOcean
              : AppColors.iceMint,
          child: const Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.shield_outlined, size: 42),
                SizedBox(height: 12),
                Text(
                  'Your digital safety companion',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Your digital eyes against fraud.\n\n'
                  'Check suspicious links, scan QR codes, '
                  'and analyze pasted email messages.',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text('Safety tools', style: theme.textTheme.titleLarge),
        const SizedBox(height: 12),
        const _FeatureCard(
          icon: Icons.link,
          title: 'Link analysis',
          description:
              'Submit a suspicious URL for authenticated '
              'backend risk analysis.',
        ),
        const _FeatureCard(
          icon: Icons.qr_code_scanner,
          title: 'QR code safety',
          description:
              'Scan QR codes and review their content '
              'before requesting URL analysis.',
        ),
        const _FeatureCard(
          icon: Icons.mail_outline,
          title: 'Email safety',
          description:
              'Analyze pasted email text and view '
              'explainable warning indicators.',
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: onSafety,
          icon: const Icon(Icons.shield_outlined),
          label: const Text('Safety, verification and help'),
        ),
        const SizedBox(height: 20),
        const Text(
          'Never share passwords, OTPs or payment PINs '
          'with anyone claiming to provide security support.',
        ),
        const SizedBox(height: 12),
        const NotificationProtectionNote(),
      ],
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(description),
      ),
    );
  }
}

// ============================================================
// LINK ANALYSIS TAB
// ============================================================

class _LinkTab extends StatefulWidget {
  const _LinkTab({required this.isOdia});

  final bool isOdia;

  @override
  State<_LinkTab> createState() => _LinkTabState();
}

class _LinkTabState extends State<_LinkTab> {
  final _controller = TextEditingController();

  bool _consent = false;
  bool _loading = false;
  String? _message;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
      if (mounted) {
        setState(() => _message = error.message);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _message = 'Unable to assess now. Please try again later.';
        });
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Check a suspicious link',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        const Text(
          'Paste a website URL. Drusti AI will check '
          'its warning indicators through the backend '
          'without opening the website.',
        ),
        const SizedBox(height: 20),
        TextField(
          controller: _controller,
          maxLength: 2048,
          keyboardType: TextInputType.url,
          enabled: !_loading,
          decoration: const InputDecoration(
            labelText: 'Website URL',
            hintText: 'https://example.com',
            prefixIcon: Icon(Icons.link),
          ),
        ),
        CheckboxListTile(
          value: _consent,
          onChanged: _loading
              ? null
              : (value) {
                  setState(() {
                    _consent = value ?? false;
                  });
                },
          title: const Text(
            'I agree to send this URL to the '
            'Drusti AI backend for analysis.',
          ),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: _loading ? null : _analyzeLink,
          icon: const Icon(Icons.fact_check_outlined),
          label: Text(_loading ? 'Analyzing...' : 'Analyze URL'),
        ),
        if (_loading)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Center(child: CircularProgressIndicator()),
          ),
        if (_message != null) ...[
          const SizedBox(height: 20),
          Text(
            _message!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
        const SizedBox(height: 24),
        const Text(
          'Important: A low-risk result is not '
          'a guarantee that a website is safe.',
        ),
      ],
    );
  }
}

// ============================================================
// QR ANALYSIS TAB
// ============================================================

class _QrTab extends StatefulWidget {
  const _QrTab({required this.isOdia});

  final bool isOdia;

  @override
  State<_QrTab> createState() => _QrTabState();
}

class _QrTabState extends State<_QrTab> {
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
      if (mounted) {
        setState(() => _message = error.message);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _message = 'Unable to assess now. Please try again later.';
        });
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(
          child: Icon(
            Icons.qr_code_scanner,
            size: 85,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'QR Code Safety',
          style: Theme.of(context).textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        const Text(
          'Scan a QR code to review its decoded content. '
          'No website will be opened automatically.',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: _loading ? null : _scanQr,
          icon: const Icon(Icons.qr_code_scanner),
          label: const Text('Open QR camera'),
        ),
        if (_payload != null) ...[
          const SizedBox(height: 24),
          Text(
            'Decoded QR content',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SelectableText(_payload!),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _isWebUrl
                ? 'Website URL detected.'
                : 'Non-web content. Not assessed as a website URL.',
          ),
          if (_isWebUrl) ...[
            const SizedBox(height: 12),
            CheckboxListTile(
              value: _consent,
              onChanged: _loading
                  ? null
                  : (value) {
                      setState(() {
                        _consent = value ?? false;
                      });
                    },
              title: const Text(
                'I agree to send this QR URL '
                'to the backend for analysis.',
              ),
              controlAffinity: ListTileControlAffinity.leading,
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _loading ? null : _analyzeQr,
              icon: const Icon(Icons.shield_outlined),
              label: Text(_loading ? 'Analyzing...' : 'Analyze QR URL'),
            ),
          ],
        ],
        if (_loading)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Center(child: CircularProgressIndicator()),
          ),
        if (_message != null) ...[
          const SizedBox(height: 16),
          Text(
            _message!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
      ],
    );
  }
}

// ============================================================
// EMAIL ANALYSIS TAB
// ============================================================

class _EmailTab extends StatefulWidget {
  const _EmailTab({required this.isOdia});

  final bool isOdia;

  @override
  State<_EmailTab> createState() => _EmailTabState();
}

class _EmailTabState extends State<_EmailTab> {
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
      setState(() {
        _message = 'Enter some email text first.';
      });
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
      if (mounted) {
        setState(() => _message = error.message);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _message = 'Unable to assess now. Please try again later.';
        });
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Check a suspicious email',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        const Text(
          'Paste the email content you want to check. '
          'Remove passwords, OTPs and unnecessary '
          'personal details first.',
        ),
        const SizedBox(height: 20),
        TextField(
          controller: _subject,
          enabled: !_loading,
          maxLength: 300,
          decoration: const InputDecoration(labelText: 'Subject (optional)'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _sender,
          enabled: !_loading,
          maxLength: 320,
          decoration: const InputDecoration(
            labelText: 'Claimed sender (optional)',
            hintText: 'alerts@example.com',
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _body,
          enabled: !_loading,
          minLines: 5,
          maxLines: 9,
          maxLength: 5000,
          decoration: const InputDecoration(
            labelText: 'Email message text',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 16),
        CheckboxListTile(
          value: _consent,
          onChanged: _loading
              ? null
              : (value) {
                  setState(() {
                    _consent = value ?? false;
                  });
                },
          title: const Text(
            'I agree to send this email content '
            'to the Drusti AI backend for analysis.',
          ),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: _loading ? null : _analyzeEmail,
          icon: const Icon(Icons.mark_email_read_outlined),
          label: Text(_loading ? 'Analyzing...' : 'Analyze email'),
        ),
        if (_loading)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Center(child: CircularProgressIndicator()),
          ),
        if (_message != null) ...[
          const SizedBox(height: 20),
          Text(
            _message!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
        const SizedBox(height: 24),
        const Text(
          'An email sender address alone does not prove '
          'who actually sent a message.',
        ),
      ],
    );
  }
}

// ============================================================
// SETTINGS TAB
// ============================================================

class _SettingsTab extends StatelessWidget {
  const _SettingsTab({
    required this.isOdia,
    required this.onLanguageChanged,
    required this.onSafety,
  });

  final bool isOdia;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onSafety;

  Future<void> _runLiveApiTest(
    BuildContext context, {
    required bool smsTest,
  }) async {
    final title = smsTest ? 'Live SMS API test' : 'Live URL API test';

    final endpoint = smsTest ? '/api/analyze/text' : '/api/analyze/url';

    final payload = smsTest
        ? <String, String>{
            'source': 'sms',
            'text':
                'Your bank KYC will be blocked. '
                'Share your OTP immediately.',
            'subject': '',
            'sender': '',
          }
        : <String, String>{
            'source': 'manual',
            'url': 'https://example.com/verify',
          };

    void showFailure(String message) {
      if (!context.mounted) return;

      showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(title),
          content: SelectableText(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    }

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      showFailure('Please sign in first.');
      return;
    }

    try {
      await user.reload();

      final refreshedUser = FirebaseAuth.instance.currentUser;

      if (refreshedUser == null || !refreshedUser.emailVerified) {
        showFailure('Please sign in with a verified Firebase account.');
        return;
      }

      // Keep the Firebase ID token only in memory.
      // Never print, save, or display it.
      final token = await refreshedUser.getIdToken(true);

      if (token == null || token.isEmpty) {
        showFailure('Could not obtain Firebase ID token.');
        return;
      }

      final response = await http
          .post(
            Uri.parse(
              'https://drusti-ai-backend.onrender.com'
              '$endpoint',
            ),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(payload),
          )
          .timeout(const Duration(seconds: 60));

      Map<String, dynamic>? body;

      try {
        final decoded = jsonDecode(response.body);

        if (decoded is Map<String, dynamic>) {
          body = decoded;
        }
      } catch (_) {
        body = null;
      }

      const requiredFields = [
        'risk_level',
        'scam_type',
        'signals',
        'reasons',
        'safe_actions',
        'limitations',
      ];

      final sixFieldsPresent =
          body != null && requiredFields.every(body.containsKey);

      final exactlySixFields = sixFieldsPresent && body.length == 6;

      DrustiAnalysisResult? parsedResult;

      if (response.statusCode == 200 && exactlySixFields) {
        try {
          parsedResult = DrustiAnalysisResult.fromJson(body);
        } catch (_) {
          parsedResult = null;
        }
      }

      if (!context.mounted) return;

      final result = parsedResult;

      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: SelectableText(
              'Endpoint: $endpoint\n'
              'HTTP status: ${response.statusCode}\n'
              'All six required fields: '
              '${sixFieldsPresent ? "YES" : "NO"}\n'
              'Exactly six fields: '
              '${exactlySixFields ? "YES" : "NO"}\n'
              'Response parsing: '
              '${result != null ? "PASS" : "FAIL"}\n'
              'Authentication/API error: '
              '${response.statusCode == 200 ? "NONE REPORTED" : "HTTP ${response.statusCode}"}\n'
              'Risk: ${result?.riskLevel ?? "Not available"}\n\n'
              'Tap View Flutter Result to verify '
              'the result screen.',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close'),
            ),
            if (result != null)
              FilledButton(
                onPressed: () {
                  Navigator.pop(dialogContext);

                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => AnalysisResultScreen(
                        result: result,
                        sourceLabel: title,
                        isOdia: isOdia,
                      ),
                    ),
                  );
                },
                child: const Text('View Flutter Result'),
              ),
          ],
        ),
      );
    } catch (_) {
      showFailure(
        'Request failed before a usable HTTP response '
        'was received.\n'
        'HTTP status: NOT AVAILABLE\n'
        'Check internet, Firebase authentication, '
        'and backend availability. '
        'No token or private information was displayed.',
      );
    }
  }

  // Preserved from your existing November 12 home screen.
  Future<void> _testBackendVerification(BuildContext context) async {
    void showResult(String message) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), duration: const Duration(seconds: 8)),
      );
    }

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      showResult('Please sign in first.');
      return;
    }

    try {
      await user.reload();

      final refreshedUser = FirebaseAuth.instance.currentUser;

      if (refreshedUser == null) {
        showResult('Please sign in again.');
        return;
      }

      if (!refreshedUser.emailVerified) {
        showResult('Email is not verified. Verify it first.');
        return;
      }

      // Retrieve token in memory only.
      // Never print, save or display the token.
      final token = await refreshedUser.getIdToken(true);

      if (token == null || token.isEmpty) {
        showResult('Could not retrieve Firebase token.');
        return;
      }

      final response = await http
          .get(
            Uri.parse(
              'https://drusti-ai-backend.onrender.com'
              '/api/verification',
            ),
            headers: {
              'Authorization': 'Bearer $token',
              'Accept': 'application/json',
            },
          )
          .timeout(const Duration(seconds: 60));

      bool directoryReturned = false;
      int serviceCount = 0;

      if (response.statusCode == 200) {
        try {
          final decoded = jsonDecode(response.body);

          if (decoded is Map<String, dynamic>) {
            final services = decoded['services'];

            if (services is List) {
              serviceCount = services.length;
              directoryReturned = services.isNotEmpty;
            }
          }
        } catch (_) {
          directoryReturned = false;
        }
      }

      showResult(
        'HTTP ${response.statusCode} | '
        'Directory returned: $directoryReturned | '
        'Services: $serviceCount',
      );
    } catch (_) {
      showResult(
        'Request failed. Check internet, '
        'login and backend availability.',
      );
    }
  }

  Future<void> _signOut(BuildContext context) async {
    try {
      await GoogleAuthService.instance.signOut();
      // Erase temporary history and revoke matching
      // consent after a successful sign-out.
      DomainMatchSession.instance.setConsent(false);
    } catch (_) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not sign out. Please try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Account', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text('Signed-in email'),
                subtitle: Text(user?.email ?? 'Not available'),
              ),
              ListTile(
                leading: const Icon(Icons.verified_user_outlined),
                title: const Text('Email verification'),
                subtitle: Text(
                  user?.emailVerified == true ? 'Verified' : 'Not verified',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text('Appearance', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        const ThemeModeSelector(),
        const SizedBox(height: 20),
        Text('Language', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        SegmentedButton<bool>(
          selected: {isOdia},
          segments: const [
            ButtonSegment(value: false, label: Text('English')),
            ButtonSegment(value: true, label: Text('ଓଡ଼ିଆ')),
          ],
          onSelectionChanged: (values) {
            onLanguageChanged(values.first);
          },
        ),
        const SizedBox(height: 12),
        const Text(
          'Odia interface headings are preliminary. '
          'Detailed backend explanations use English '
          'fallback until reviewed translations are integrated.',
        ),
        const SizedBox(height: 24),
        ListTile(
          leading: const Icon(Icons.notifications_outlined),
          title: const Text('Notification monitoring'),
          subtitle: Text(
            kNotificationProtectionEnabled
                ? 'Managed through Android notification access. '
                      'Protected notification text may be unavailable.'
                : 'Not included in this build. See the note on the Home tab.',
          ),
        ),

        const SizedBox(height: 12),

        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const DomainHistoryPreviewScreen(),
              ),
            );
          },
          icon: const Icon(Icons.history_outlined),
          label: const Text('Temporary domain matching'),
        ),

        const SizedBox(height: 8),

        const Text(
          'Optional exact-host matching between successful '
          'manual URL and QR URL checks. Consent is required. '
          'Only temporary in-memory hostnames are retained. '
          'No SMS matching or secure fingerprints are implemented.',
        ),

        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: onSafety,
          icon: const Icon(Icons.shield_outlined),
          label: const Text('Safety, help and official links'),
        ),
        const SizedBox(height: 16),

        const SizedBox(height: 20),
        Text(
          'Live backend integration tests',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        const Text(
          'Developer-only synthetic test requests. '
          'Run each test once and record the actual '
          'HTTP and Flutter results.',
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => _runLiveApiTest(context, smsTest: true),
          icon: const Icon(Icons.sms_outlined),
          label: const Text('Test live SMS API'),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => _runLiveApiTest(context, smsTest: false),
          icon: const Icon(Icons.link_outlined),
          label: const Text('Test live URL API'),
        ),
        const SizedBox(height: 20),

        FilledButton.icon(
          onPressed: () => _testBackendVerification(context),
          icon: const Icon(Icons.verified_user_outlined),
          label: const Text('Test protected backend verification'),
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () => _signOut(context),
          icon: const Icon(Icons.logout),
          label: const Text('Sign out'),
        ),
      ],
    );
  }
}
