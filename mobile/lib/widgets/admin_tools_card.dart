import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../screens/analysis_result_screen.dart';
import '../services/drusti_api_service.dart';
import '../theme/app_theme.dart';

/// Developer / team tools. Only built for the admin account.
class AdminToolsCard extends StatelessWidget {
  const AdminToolsCard({super.key, required this.isOdia});

  final bool isOdia;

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

      // Token stays in memory only. Never print, save or display it.
      final token = await refreshedUser.getIdToken(true);

      if (token == null || token.isEmpty) {
        showFailure('Could not obtain Firebase ID token.');
        return;
      }

      final response = await http
          .post(
            Uri.parse('https://drusti-ai-backend.onrender.com$endpoint'),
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
              'Response parsing: ${result != null ? "PASS" : "FAIL"}\n'
              'Authentication/API error: '
              '${response.statusCode == 200 ? "NONE REPORTED" : "HTTP ${response.statusCode}"}\n'
              'Risk: ${result?.riskLevel ?? "Not available"}\n\n'
              'Tap View Flutter Result to verify the result screen.',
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
        'Request failed before a usable HTTP response was received.\n'
        'HTTP status: NOT AVAILABLE\n'
        'Check internet, Firebase authentication, and backend '
        'availability. No token or private information was displayed.',
      );
    }
  }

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

      final token = await refreshedUser.getIdToken(true);

      if (token == null || token.isEmpty) {
        showResult('Could not retrieve Firebase token.');
        return;
      }

      final response = await http
          .get(
            Uri.parse(
              'https://drusti-ai-backend.onrender.com/api/verification',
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
        'Request failed. Check internet, login and backend availability.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: p.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: p.accent.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.admin_panel_settings_outlined, color: p.accent),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Admin tools',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: p.heading,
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
                  'TEAM ONLY',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                    color: p.onSecondaryButton,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Synthetic test requests to the live backend.',
            style: TextStyle(fontSize: 14, color: p.secondaryText),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _runLiveApiTest(context, smsTest: true),
              icon: const Icon(Icons.sms_outlined),
              label: const Text('Test live SMS API'),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _runLiveApiTest(context, smsTest: false),
              icon: const Icon(Icons.link_outlined),
              label: const Text('Test live URL API'),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _testBackendVerification(context),
              icon: const Icon(Icons.verified_user_outlined),
              label: const Text('Test protected backend verification'),
            ),
          ),
        ],
      ),
    );
  }
}
