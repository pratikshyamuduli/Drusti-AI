import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'dart:convert';

import 'package:http/http.dart' as http;

import '../services/google_auth_service.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const _titles = [
    'Home',
    'Check a Link',
    'Scan QR',
    'Check Email',
    'Settings',
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      const _HomeTab(),
      const _LinkTab(),
      const _QrTab(),
      const _EmailTab(),
      const _SettingsTab(),
    ];

    return Scaffold(
      appBar: AppBar(title: Text('Drusti AI • ${_titles[_selectedIndex]}')),
      body: SafeArea(
        child: IndexedStack(index: _selectedIndex, children: pages),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(icon: Icon(Icons.link), label: 'Link'),
          NavigationDestination(icon: Icon(Icons.qr_code_scanner), label: 'QR'),
          NavigationDestination(icon: Icon(Icons.mail_outline), label: 'Email'),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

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
                  'Explore tools for checking suspicious '
                  'links, QR codes and email messages.',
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
          description: 'Prepare a suspicious URL for a future security check.',
        ),
        const _FeatureCard(
          icon: Icons.qr_code_scanner,
          title: 'QR code safety',
          description: 'QR scanning and URL extraction are planned.',
        ),
        const _FeatureCard(
          icon: Icons.mail_outline,
          title: 'Email safety',
          description: 'Prepare suspicious email text for analysis.',
        ),
        const SizedBox(height: 20),
        const Text(
          'Never share passwords, OTPs or payment PINs '
          'with anyone claiming to provide security support.',
        ),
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

class _LinkTab extends StatefulWidget {
  const _LinkTab();

  @override
  State<_LinkTab> createState() => _LinkTabState();
}

class _LinkTabState extends State<_LinkTab> {
  final _controller = TextEditingController();
  String? _message;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _prepareLink() {
    final value = _controller.text.trim();
    final uri = Uri.tryParse(value);

    if (uri == null ||
        !uri.hasAuthority ||
        (uri.scheme != 'http' && uri.scheme != 'https')) {
      setState(() {
        _message = 'Enter a valid http:// or https:// URL.';
      });
      return;
    }

    setState(() {
      _message =
          'URL format accepted. AI analysis is not yet '
          'connected. No safety assessment has been performed.';
    });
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
          'Paste a link. This initial screen validates its '
          'format only; it does not determine whether it is safe.',
        ),
        const SizedBox(height: 20),
        TextField(
          controller: _controller,
          keyboardType: TextInputType.url,
          decoration: const InputDecoration(
            labelText: 'Website URL',
            hintText: 'https://example.com',
            prefixIcon: Icon(Icons.link),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: _prepareLink,
          icon: const Icon(Icons.fact_check_outlined),
          label: const Text('Validate URL format'),
        ),
        if (_message != null) ...[const SizedBox(height: 20), Text(_message!)],
      ],
    );
  }
}

class _QrTab extends StatelessWidget {
  const _QrTab();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.qr_code_scanner,
              size: 90,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 20),
            Text(
              'QR Code Safety',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            const Text(
              'QR scanning is planned for the next '
              'implementation stage. Do not open unknown '
              'QR-code links without checking their destination.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _EmailTab extends StatefulWidget {
  const _EmailTab();

  @override
  State<_EmailTab> createState() => _EmailTabState();
}

class _EmailTabState extends State<_EmailTab> {
  final _controller = TextEditingController();
  String? _message;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Check an email',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        const Text(
          'Paste the message text. Remove passwords, '
          'OTP codes and unnecessary personal details first.',
        ),
        const SizedBox(height: 20),
        TextField(
          controller: _controller,
          minLines: 5,
          maxLines: 9,
          decoration: const InputDecoration(
            labelText: 'Email message text',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () {
            setState(() {
              _message = _controller.text.trim().isEmpty
                  ? 'Enter some email text first.'
                  : 'Text received locally. AI analysis '
                        'is not yet connected.';
            });
          },
          icon: const Icon(Icons.text_snippet_outlined),
          label: const Text('Prepare email text'),
        ),
        if (_message != null) ...[const SizedBox(height: 20), Text(_message!)],
      ],
    );
  }
}

class _SettingsTab extends StatelessWidget {
  const _SettingsTab();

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

      // Retrieve the token in memory only.
      // Never print, save or display it.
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
          // Do not display response contents.
          directoryReturned = false;
        }
      }

      showResult(
        'HTTP ${response.statusCode} | '
        'Directory returned: $directoryReturned | '
        'Services: $serviceCount',
      );
    } catch (_) {
      // Do not expose exception details or credentials.
      showResult(
        'Request failed. Check internet, '
        'login and backend availability.',
      );
    }
  }

  Future<void> _signOut(BuildContext context) async {
    try {
      await GoogleAuthService.instance.signOut();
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
        const ListTile(
          leading: Icon(Icons.notifications_outlined),
          title: Text('Notification monitoring'),
          subtitle: Text('Not enabled in this version'),
        ),
        const ListTile(
          leading: Icon(Icons.info_outline),
          title: Text('About Drusti AI'),
          subtitle: Text('Digital safety MVP'),
        ),

        const SizedBox(height: 20),

        FilledButton.icon(
          onPressed: () => _testBackendVerification(context),
          icon: const Icon(Icons.verified_user_outlined),
          label: const Text('Test protected backend verification'),
        ),

        const SizedBox(height: 12),

        const SizedBox(height: 20),
        OutlinedButton.icon(
          onPressed: () => _signOut(context),
          icon: const Icon(Icons.logout),
          label: const Text('Sign out'),
        ),
      ],
    );
  }
}
