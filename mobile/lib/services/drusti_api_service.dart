import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

class DrustiApiException implements Exception {
  const DrustiApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class DrustiAnalysisResult {
  const DrustiAnalysisResult({
    required this.riskLevel,
    required this.scamType,
    required this.signals,
    required this.reasons,
    required this.safeActions,
    required this.limitations,
  });

  final String riskLevel;
  final String scamType;
  final List<String> signals;
  final List<String> reasons;
  final List<String> safeActions;
  final String limitations;

  factory DrustiAnalysisResult.fromJson(Map<String, dynamic> json) {
    List<String> readList(String key) {
      final value = json[key];

      if (value is! List) {
        throw const FormatException('Invalid analysis response');
      }

      if (value.any((item) => item is! String)) {
        throw const FormatException('Invalid analysis response');
      }

      return List<String>.from(value);
    }

    final risk = json['risk_level'];
    final scamType = json['scam_type'];
    final limitations = json['limitations'];

    if (risk is! String ||
        !const ['low', 'medium', 'high', 'unable_to_assess'].contains(risk) ||
        scamType is! String ||
        limitations is! String) {
      throw const FormatException('Invalid analysis response');
    }

    return DrustiAnalysisResult(
      riskLevel: risk,
      scamType: scamType,
      signals: readList('signals'),
      reasons: readList('reasons'),
      safeActions: readList('safe_actions'),
      limitations: limitations,
    );
  }
}

class OfficialService {
  const OfficialService({
    required this.name,
    required this.officialUrl,
    required this.purpose,
    required this.checkedOn,
  });

  final String name;
  final String officialUrl;
  final String purpose;
  final String checkedOn;

  factory OfficialService.fromJson(Map<String, dynamic> json) {
    final name = json['name'];
    final url = json['official_url'];
    final purpose = json['purpose'];
    final checkedOn = json['checked_on'];

    if (name is! String ||
        url is! String ||
        purpose is! String ||
        checkedOn is! String) {
      throw const FormatException('Invalid verification response');
    }

    return OfficialService(
      name: name,
      officialUrl: url,
      purpose: purpose,
      checkedOn: checkedOn,
    );
  }
}

class DrustiApiService {
  DrustiApiService._();

  static const baseUrl = 'https://drusti-ai-backend.onrender.com';

  static Future<String> _getToken() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw const DrustiApiException(
        'Please sign in before using online analysis.',
      );
    }

    try {
      await user.reload();

      final refreshedUser = FirebaseAuth.instance.currentUser;

      if (refreshedUser == null) {
        throw const DrustiApiException('Please sign in again.');
      }

      if (!refreshedUser.emailVerified) {
        throw const DrustiApiException(
          'Please verify your email before using online analysis.',
        );
      }

      final token = await refreshedUser.getIdToken(true);

      if (token == null || token.isEmpty) {
        throw const DrustiApiException(
          'Firebase authentication is unavailable.',
        );
      }

      // Token remains in memory; never log or display it.
      return token;
    } on FirebaseAuthException catch (error) {
      // Distinguish internet failures from genuine session errors.
      if (error.code == 'network-request-failed' ||
          error.code == 'web-network-request-failed') {
        throw const DrustiApiException(
          'Network unavailable. Check your internet connection '
          'and try again. No analysis was completed.',
        );
      }

      throw const DrustiApiException(
        'Could not verify your session. Sign in and try again.',
      );
    }
  }

  static void _checkStatus(int statusCode) {
    switch (statusCode) {
      case 200:
        return;
      case 401:
        throw const DrustiApiException(
          'Session rejected. Please sign in again.',
        );
      case 403:
        throw const DrustiApiException('Verify your email before continuing.');
      case 413:
        throw const DrustiApiException('Submitted content is too large.');
      case 422:
        throw const DrustiApiException('Please check the submitted input.');
      case 429:
        throw const DrustiApiException(
          'Too many requests. Please try again later.',
        );
      case 503:
        throw const DrustiApiException(
          'Authentication service is temporarily unavailable.',
        );
      default:
        throw const DrustiApiException(
          'Unable to assess now. Please try again later.',
        );
    }
  }

  static Future<Map<String, dynamic>> _post(
    String endpoint,
    Map<String, dynamic> payload,
  ) async {
    final token = await _getToken();

    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl$endpoint'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(payload),
          )
          .timeout(const Duration(seconds: 60));

      _checkStatus(response.statusCode);

      final decoded = jsonDecode(response.body);

      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Unexpected server response');
      }

      return decoded;
    } on DrustiApiException {
      rethrow;
    } catch (_) {
      throw const DrustiApiException(
        'Unable to assess. Check internet and try again.',
      );
    }
  }

  static Future<DrustiAnalysisResult> analyzeUrl({
    required String url,
    required String source,
  }) async {
    if (!const ['manual', 'qr', 'sms', 'email'].contains(source)) {
      throw const DrustiApiException('Invalid URL source.');
    }

    final value = url.trim();
    final uri = Uri.tryParse(value);

    if (value.length > 2048 ||
        uri == null ||
        !uri.hasAuthority ||
        uri.host.isEmpty ||
        !(uri.scheme == 'https' || uri.scheme == 'http')) {
      throw const DrustiApiException('Enter a valid http:// or https:// URL.');
    }

    final data = await _post('/api/analyze/url', {
      'source': source,
      'url': value,
    });

    try {
      return DrustiAnalysisResult.fromJson(data);
    } catch (_) {
      throw const DrustiApiException(
        'Unable to assess: unexpected server response.',
      );
    }
  }

  static Future<DrustiAnalysisResult> analyzeEmail({
    required String subject,
    required String sender,
    required String body,
  }) async {
    if (body.trim().isEmpty ||
        body.length > 5000 ||
        subject.length > 300 ||
        sender.length > 320) {
      throw const DrustiApiException(
        'Enter email text within the allowed length limits.',
      );
    }

    final data = await _post('/api/analyze/text', {
      'source': 'email',
      'text': body.trim(),
      'subject': subject.trim(),
      'sender': sender.trim(),
    });

    try {
      return DrustiAnalysisResult.fromJson(data);
    } catch (_) {
      throw const DrustiApiException(
        'Unable to assess: unexpected server response.',
      );
    }
  }

  static Future<DrustiAnalysisResult> analyzeSms({required String text}) async {
    final value = text.trim();

    // Backend limit is 12,000 bytes and Odia uses 3 bytes per letter,
    // so keep SMS well below the 5,000-character server limit.
    if (value.isEmpty || value.length > 1500) {
      throw const DrustiApiException(
        'Enter SMS text within the allowed length limit.',
      );
    }

    final data = await _post('/api/analyze/text', {
      'source': 'sms',
      'text': value,
      'subject': '',
      'sender': '',
    });

    try {
      return DrustiAnalysisResult.fromJson(data);
    } catch (_) {
      throw const DrustiApiException(
        'Unable to assess: unexpected server response.',
      );
    }
  }

  static Future<List<OfficialService>> getOfficialServices() async {
    final token = await _getToken();

    try {
      final response = await http
          .get(
            Uri.parse('$baseUrl/api/verification'),
            headers: {
              'Authorization': 'Bearer $token',
              'Accept': 'application/json',
            },
          )
          .timeout(const Duration(seconds: 60));

      _checkStatus(response.statusCode);

      final decoded = jsonDecode(response.body);

      if (decoded is! Map<String, dynamic> || decoded['services'] is! List) {
        throw const FormatException('Invalid directory');
      }

      final services = decoded['services'] as List;

      return services.map((item) {
        if (item is! Map<String, dynamic>) {
          throw const FormatException('Invalid service');
        }
        return OfficialService.fromJson(item);
      }).toList();
    } on DrustiApiException {
      rethrow;
    } catch (_) {
      throw const DrustiApiException(
        'Official directory unavailable. Please try again later.',
      );
    }
  }
}
