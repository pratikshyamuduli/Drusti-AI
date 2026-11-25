import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';

import '../config/admin_access.dart';
import '../screens/domain_history_preview_screen.dart';
import '../screens/feedback_screen.dart';
import '../screens/info_screens.dart';
import '../services/domain_match_session.dart';
import '../services/google_auth_service.dart';
import '../theme/app_theme.dart';
import 'admin_tools_card.dart';
import 'check_ui.dart';
import 'theme_mode_selector.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({
    super.key,
    required this.isOdia,
    required this.onLanguageChanged,
    required this.onSafety,
    this.onBack,
  });

  final bool isOdia;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onSafety;
  final VoidCallback? onBack;

  Future<void> _signOut(BuildContext context) async {
    try {
      await GoogleAuthService.instance.signOut();
      // Erase temporary history and revoke matching consent.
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
    final p = AppPalette.of(context);
    final user = FirebaseAuth.instance.currentUser;
    final email = user?.email ?? 'Not available';
    final verified = user?.emailVerified == true;
    final initial = email.isNotEmpty && email != 'Not available'
        ? email[0].toUpperCase()
        : '?';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      children: [
        RiseIn(
          child: Row(
            children: [
              if (onBack != null)
                IconButton(
                  tooltip: 'Back',
                  onPressed: onBack,
                  icon: Icon(Icons.arrow_back, color: p.heading),
                ),
              Text(
                'Settings',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: p.heading,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        RiseIn(
          delayMs: 60,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: p.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: p.border),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: p.primaryButton,
                  child: Text(
                    initial,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: p.onPrimaryButton,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        email,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: p.heading,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: p.secondaryButton,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              verified
                                  ? Icons.verified_outlined
                                  : Icons.error_outline,
                              size: 14,
                              color: p.onSecondaryButton,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              verified ? 'Verified' : 'Not verified',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: p.onSecondaryButton,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        RiseIn(
          delayMs: 120,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 8),
                child: Text(
                  'APPEARANCE',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                    color: p.secondaryText,
                  ),
                ),
              ),
              const ThemeModeSelector(),
            ],
          ),
        ),
        const SizedBox(height: 18),
        RiseIn(
          delayMs: 160,
          child: _Group(
            title: 'Language',
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SegmentedButton<bool>(
                      selected: {isOdia},
                      segments: const [
                        ButtonSegment(value: false, label: Text('English')),
                        ButtonSegment(value: true, label: Text('ଓଡ଼ିଆ')),
                      ],
                      onSelectionChanged: (values) =>
                          onLanguageChanged(values.first),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Odia headings are preliminary. Detailed explanations '
                      'stay in English for now.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.35,
                        color: p.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        RiseIn(
          delayMs: 200,
          child: _Group(
            title: 'More',
            children: [
              _Tile(
                icon: Icons.shield_outlined,
                title: 'Safety and help',
                subtitle: 'Official links and how to verify',
                onTap: onSafety,
              ),
              _Divider(color: p.border),
              _Tile(
                icon: Icons.history_outlined,
                title: 'Temporary domain matching',
                subtitle: 'Optional. Kept in memory, needs your consent',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const DomainHistoryPreviewScreen(),
                    ),
                  );
                },
              ),
              _Divider(color: p.border),
              _Tile(
                icon: Icons.flag_outlined,
                title: 'Report a mistake',
                subtitle: 'Wrong result or missed scam? Tell us.',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const FeedbackScreen(),
                    ),
                  );
                },
              ),
              _Divider(color: p.border),
              _Tile(
                icon: Icons.explore_outlined,
                title: 'Explore features',
                subtitle: 'Tap a card to learn what it does',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const FeatureGuideScreen(),
                    ),
                  );
                },
              ),
              _Divider(color: p.border),
              _Tile(
                icon: Icons.help_outline,
                title: 'Help and user guide',
                subtitle: 'How to use Drusti AI',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const HelpGuideScreen(),
                    ),
                  );
                },
              ),
              _Divider(color: p.border),
              _Tile(
                icon: Icons.lock_outline,
                title: 'Privacy and permissions',
                subtitle: 'Camera, notifications and online analysis',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const PrivacyScreen(),
                    ),
                  );
                },
              ),
              _Divider(color: p.border),
              _Tile(
                icon: Icons.info_outline,
                title: 'About Drusti AI',
                subtitle: 'Our purpose and team',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const AboutScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        if (isAdminUser(user)) ...[
          const SizedBox(height: 18),
          RiseIn(delayMs: 240, child: AdminToolsCard(isOdia: isOdia)),
        ],
        const SizedBox(height: 22),
        RiseIn(
          delayMs: 280,
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _signOut(context),
              icon: const Icon(Icons.logout),
              label: const Text('Sign out'),
            ),
          ),
        ),
      ],
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            title.toUpperCase(),
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
              color: p.secondaryText,
            ),
          ),
        ),
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: p.card,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: p.border),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Divider(height: 1, thickness: 1, indent: 70, color: color);
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: p.secondaryButton,
              ),
              child: Icon(icon, size: 22, color: p.accent),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: p.heading,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.3,
                      color: p.secondaryText,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(Icons.chevron_right, color: p.secondaryText),
          ],
        ),
      ),
    );
  }
}
