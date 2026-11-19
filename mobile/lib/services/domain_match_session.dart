import 'package:flutter/foundation.dart';

/// Temporary, consented, in-memory exact-host matching.
///
/// Does not use persistent storage, HMAC, SMS access,
/// or cryptographic fingerprints.
class DomainMatchSession extends ChangeNotifier {
  DomainMatchSession._();

  static final DomainMatchSession instance = DomainMatchSession._();

  bool _consentEnabled = false;

  final Map<String, Set<String>> _hosts = {};

  bool get consentEnabled => _consentEnabled;

  Map<String, List<String>> get history => {
    for (final entry in _hosts.entries) entry.key: entry.value.toList()..sort(),
  };

  void setConsent(bool enabled) {
    if (_consentEnabled == enabled) return;

    _consentEnabled = enabled;

    if (!enabled) {
      _hosts.clear();
    }

    notifyListeners();
  }

  void clearHistory() {
    _hosts.clear();
    notifyListeners();
  }

  /// Called only after a successful, user-approved
  /// manual URL or QR URL analysis.
  String? recordSuccessfulUrl({required String url, required String source}) {
    if (!_consentEnabled) return null;

    if (source != 'manual' && source != 'qr') {
      return null;
    }

    final uri = Uri.tryParse(url.trim());

    if (uri == null ||
        !uri.hasAuthority ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.host.isEmpty) {
      return null;
    }

    // Normalize host casing and one terminal dot.
    // This is exact-host matching, not public-suffix
    // or registrable-domain matching.
    final host = uri.host.toLowerCase().replaceFirst(RegExp(r'\.$'), '');

    if (host.isEmpty) return null;

    final existingSources = _hosts[host];

    if (existingSources == null) {
      // Keep this temporary history deliberately small.
      if (_hosts.length >= 30) {
        _hosts.remove(_hosts.keys.first);
      }

      _hosts[host] = {source};
      notifyListeners();

      return 'No previous cross-channel match for $host.';
    }

    final differentSourceObserved =
        existingSources.isNotEmpty && !existingSources.contains(source);

    existingSources.add(source);
    notifyListeners();

    if (differentSourceObserved) {
      return 'Same hostname seen in manual URL and QR checks: '
          '$host. This does not prove fraud.';
    }

    if (existingSources.length >= 2) {
      return 'This hostname has already appeared in both '
          'manual URL and QR checks: $host. '
          'This does not prove fraud.';
    }

    return 'Hostname already checked in this source: $host.';
  }
}
