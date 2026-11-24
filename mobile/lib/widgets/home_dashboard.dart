// ignore_for_file: unused_element
import '../screens/feedback_screen.dart';
import '../screens/analysis_result_screen.dart';
import '../services/domain_match_session.dart';
import '../services/drusti_api_service.dart';
import '../services/language_settings.dart';
import 'check_ui.dart';

import 'dart:async';
import 'dart:math' as math;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';

import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';
import 'drusti_logo.dart';
import 'notification_protection_note.dart';

/// The Home tab: greeting, quick actions, tips and official help.
///
/// [onOpenTab] switches the bottom navigation tab
/// (1 = Link, 2 = QR, 3 = Email, 4 = SMS).
class HomeDashboard extends StatelessWidget {
  const HomeDashboard({
    super.key,
    required this.onSafety,
    required this.onOpenTab,
    required this.onSettings,
  });

  final VoidCallback onSafety;
  final ValueChanged<int> onOpenTab;
  final VoidCallback onSettings;

  String _greeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String _name() {
    final user = FirebaseAuth.instance.currentUser;
    final display = user?.displayName?.trim();

    if (display != null && display.isNotEmpty) return display;

    final email = user?.email;

    if (email != null && email.contains('@')) {
      return email.split('@').first;
    }

    return '';
  }

  Future<void> _openOfficial(BuildContext context, String value) async {
    final uri = Uri.tryParse(value);

    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty) {
      _toast(context, 'Invalid official website address.');
      return;
    }

    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);

      if (!opened && context.mounted) {
        _toast(context, 'Could not open the official website.');
      }
    } catch (_) {
      if (context.mounted) {
        _toast(context, 'Could not open the official website.');
      }
    }
  }

  void _toast(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final name = _name();
    final hello = context.tr(_greeting());
    final greeting = name.isEmpty ? hello : '$hello, $name';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        _Rise(
          child: Row(
            children: [
              const DrustiLogo(size: 50),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Drusti AI',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.3,
                        color: p.heading,
                      ),
                    ),
                    Text(
                      'Your digital eyes against fraud.',
                      style: TextStyle(fontSize: 14, color: p.secondaryText),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Settings',
                onPressed: onSettings,
                icon: Icon(Icons.settings_outlined, color: p.accent),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _Rise(
          delayMs: 60,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                greeting,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.2,
                  color: p.secondaryText,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'What should we check for you?',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  height: 1.1,
                  color: p.heading,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const _Rise(delayMs: 120, child: _QuickLinkCheck()),
        const SizedBox(height: 26),
        const _Rise(child: _SectionTitle('Safety tips')),
        const SizedBox(height: 4),
        const _Rise(child: _TipsCarousel()),
        const SizedBox(height: 14),
        _Rise(
          child: _FeaturedCard(
            onTap: onSafety,
            onOpen: (url) => _openOfficial(context, url),
          ),
        ),
        const SizedBox(height: 30),
        _Rise(
          child: _FeedbackCard(
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const FeedbackScreen())),
          ),
        ),
        const SizedBox(height: 24),
        const _Rise(child: NotificationProtectionNote()),
      ],
    );
  }
}

// ------------------------------------------------------------
// Small building blocks
// ------------------------------------------------------------

/// Fades and slides its child up when it first appears.
class _Rise extends StatelessWidget {
  const _Rise({required this.child, this.delayMs = 0});

  final Widget child;
  final int delayMs;

  @override
  Widget build(BuildContext context) {
    final total = 550 + delayMs;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(delayMs / total, 1.0, curve: Curves.easeOutCubic),
      child: child,
      builder: (context, t, child) {
        return Opacity(
          opacity: t.clamp(0.0, 1.0).toDouble(),
          child: Transform.translate(
            offset: Offset(0, 28 * (1 - t)),
            child: child,
          ),
        );
      },
    );
  }
}

/// Shrinks slightly while pressed, like the video's tap feedback.
class _Pressable extends StatefulWidget {
  const _Pressable({
    required this.onTap,
    required this.child,
    this.pressedScale = 0.96,
  });

  final VoidCallback onTap;
  final Widget child;
  final double pressedScale;

  @override
  State<_Pressable> createState() => _PressableState();
}

class _PressableState extends State<_Pressable> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _down = true),
        onTapUp: (_) => setState(() => _down = false),
        onTapCancel: () => setState(() => _down = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _down ? widget.pressedScale : 1.0,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          child: widget.child,
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Text(
            title.toUpperCase(),
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
              color: p.heading,
            ),
          ),
        ),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          color: p.inputBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: p.border),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                Icon(Icons.search, color: p.accent),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Paste a link to check…',
                    style: TextStyle(fontSize: 16, color: p.secondaryText),
                  ),
                ),
                Icon(Icons.arrow_forward, color: p.accent),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// Safety tips: banners that slide on their own
// ------------------------------------------------------------

class _TipData {
  const _TipData(this.marker, this.title, this.body, this.icon, this.colors);

  final String marker;
  final String title;
  final String body;
  final IconData icon;
  final List<Color> colors;
}

class _TipsCarousel extends StatefulWidget {
  const _TipsCarousel();

  @override
  State<_TipsCarousel> createState() => _TipsCarouselState();
}

class _TipsCarouselState extends State<_TipsCarousel> {
  static const _tips = [
    _TipData(
      'NEVER SHARE',
      'Your OTP is only for you.',
      'No bank, courier or "support agent" needs it.',
      Icons.sms_outlined,
      [Color(0xFF0F766E), Color(0xFF087E8B)],
    ),
    _TipData(
      'CHECK FIRST',
      'Look before you click.',
      'Paste the link here instead of opening it.',
      Icons.link,
      [Color(0xFF087E8B), Color(0xFF0B2838)],
    ),
    _TipData(
      'BANK SAFETY',
      'Banks never ask for your PIN.',
      'If someone does, stop and call your bank yourself.',
      Icons.account_balance_outlined,
      [Color(0xFF065F46), Color(0xFF0F766E)],
    ),
    _TipData(
      'ACT FAST',
      'Lost money to fraud? Call 1930.',
      'Then report it at cybercrime.gov.in.',
      Icons.call_outlined,
      [Color(0xFF0B2838), Color(0xFF0F766E)],
    ),
  ];

  static const _art = [
    'assets/images/tip_otp.webp',
    'assets/images/tip_link.webp',
    'assets/images/tip_bank.webp',
    'assets/images/tip_call.webp',
  ];

  final _controller = PageController();
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_controller.hasClients) return;

      final next = (_index + 1) % _tips.length;

      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Column(
      children: [
        SizedBox(
          height: 214,
          child: PageView.builder(
            controller: _controller,
            itemCount: _tips.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (context, i) {
              final tip = _tips[i];

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 116,
                      height: 116,
                      child: Transform.scale(
                        scale: i == 3 ? 1.3 : 1.0,
                        child: Image.asset(
                          _art[i],
                          fit: BoxFit.contain,
                          gaplessPlayback: true,
                          errorBuilder: (context, error, stack) {
                            debugPrint('Tip animation failed to load: $error');

                            return Icon(tip.icon, size: 80, color: p.accent);
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      tip.marker,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                        color: p.accent,
                      ),
                    ),
                    const SizedBox(height: 6),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        tip.title,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                          color: p.heading,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      tip.body,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.35,
                        color: p.secondaryText,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < _tips.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                height: 8,
                width: i == _index ? 24 : 8,
                decoration: BoxDecoration(
                  color: i == _index
                      ? p.primaryButton
                      : p.secondaryText.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

// ------------------------------------------------------------
// Quick checks: round chips
// ------------------------------------------------------------

class _QuickChip extends StatelessWidget {
  const _QuickChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Padding(
      padding: const EdgeInsets.only(right: 18),
      child: _Pressable(
        onTap: onTap,
        pressedScale: 0.92,
        child: SizedBox(
          width: 76,
          child: Column(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: p.secondaryButton,
                  border: Border.all(color: p.accent.withValues(alpha: 0.35)),
                ),
                child: Icon(icon, size: 28, color: p.accent),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: p.heading,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// Tools: big cards
// ------------------------------------------------------------

class _ToolCard extends StatelessWidget {
  const _ToolCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.filled,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final background = filled ? p.primaryButton : p.secondaryButton;
    final foreground = filled ? p.onPrimaryButton : p.onSecondaryButton;

    return _Pressable(
      onTap: onTap,
      child: Container(
        width: 190,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: foreground.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Asks first',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: foreground,
                    ),
                  ),
                ),
                const Spacer(),
                Icon(Icons.arrow_outward, size: 20, color: foreground),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: foreground.withValues(alpha: 0.14),
              ),
              child: Icon(icon, size: 28, color: foreground),
            ),
            const Spacer(),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: foreground,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14, color: foreground),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// Featured card: "Verify independently" with a pulsing shield
// ------------------------------------------------------------

class _RingsPainter extends CustomPainter {
  _RingsPainter(this.animation) : super(repaint: animation);

  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);

    for (var i = 0; i < 2; i++) {
      final phase = (animation.value + i / 2) % 1.0;

      canvas.drawCircle(
        center,
        16 + 18 * phase,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = Colors.white.withValues(alpha: (1 - phase) * 0.35),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingsPainter oldDelegate) => false;
}

class _FeaturedCard extends StatefulWidget {
  const _FeaturedCard({required this.onTap, required this.onOpen});

  final VoidCallback onTap;
  final ValueChanged<String> onOpen;

  @override
  State<_FeaturedCard> createState() => _FeaturedCardState();
}

class _FeaturedCardState extends State<_FeaturedCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _helpChip(IconData icon, String label, VoidCallback onTap) {
    return Expanded(
      child: _Pressable(
        onTap: onTap,
        pressedScale: 0.94,
        child: Container(
          height: 34,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 14, color: Colors.white),
                const SizedBox(width: 4),
                Text(
                  label,
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _Pressable(
      onTap: widget.onTap,
      pressedScale: 0.98,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B2838), Color(0xFF0F766E)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: 10,
              top: 6,
              width: 76,
              height: 76,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: CustomPaint(painter: _RingsPainter(_controller)),
                  ),
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      final bob = math.sin(_controller.value * 2 * math.pi) * 3;

                      return Transform.translate(
                        offset: Offset(0, bob),
                        child: child,
                      );
                    },
                    child: const Icon(
                      Icons.shield_outlined,
                      size: 38,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      'ALWAYS',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(right: 70),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Verify independently',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            height: 1.1,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Use official channels, never the link in a message.',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withValues(alpha: 0.92),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _helpChip(
                        Icons.policy_outlined,
                        'Cyber Crime',
                        () => widget.onOpen('https://cybercrime.gov.in/'),
                      ),
                      const SizedBox(width: 8),
                      _helpChip(
                        Icons.phone_android,
                        'Sanchar Saathi',
                        () => widget.onOpen('https://sancharsaathi.gov.in/'),
                      ),
                      const SizedBox(width: 8),
                      _helpChip(
                        Icons.support_agent,
                        'Helpline 1930',
                        widget.onTap,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// Official help: large cards
// ------------------------------------------------------------

class _OfficialCard extends StatelessWidget {
  const _OfficialCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.pill,
    required this.colors,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String pill;
  final List<Color> colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return _Pressable(
      onTap: onTap,
      pressedScale: 0.98,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: p.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: p.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 96,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: colors,
                ),
              ),
              child: Row(
                children: [
                  Icon(icon, size: 48, color: Colors.white),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      pill,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: p.heading,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 14, color: p.secondaryText),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// Link check right on Home: paste, tick consent, tap the arrow
// ------------------------------------------------------------

class _QuickLinkCheck extends StatefulWidget {
  const _QuickLinkCheck();

  @override
  State<_QuickLinkCheck> createState() => _QuickLinkCheckState();
}

class _QuickLinkCheckState extends State<_QuickLinkCheck> {
  final _controller = TextEditingController();

  bool _consent = false;
  bool _loading = false;
  String? _message;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _analyze() async {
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

    FocusScope.of(context).unfocus();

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
            isOdia: LanguageSettings.instance.isOdia,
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.only(left: 16, right: 6),
          decoration: BoxDecoration(
            color: p.inputBackground,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: p.border),
          ),
          child: Row(
            children: [
              Icon(Icons.search, color: p.accent),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _controller,
                  enabled: !_loading,
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.go,
                  onSubmitted: (_) => _analyze(),
                  maxLength: 2048,
                  style: TextStyle(fontSize: 16, color: p.heading),
                  decoration: InputDecoration(
                    hintText: context.tr('Paste a link to check…'),
                    counterText: '',
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _controller,
                builder: (context, value, _) {
                  if (value.text.isEmpty || _loading) {
                    return const SizedBox.shrink();
                  }

                  return IconButton(
                    tooltip: 'Clear',
                    visualDensity: VisualDensity.compact,
                    onPressed: () {
                      setState(() {
                        _controller.clear();
                        _message = null;
                      });
                    },
                    icon: Icon(Icons.close, size: 20, color: p.secondaryText),
                  );
                },
              ),
              const SizedBox(width: 4),
              Material(
                color: p.primaryButton,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: _loading ? null : _analyze,
                  child: SizedBox(
                    width: 44,
                    height: 44,
                    child: Center(
                      child: _loading
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: p.onPrimaryButton,
                              ),
                            )
                          : Icon(Icons.arrow_forward, color: p.onPrimaryButton),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: _loading ? null : () => setState(() => _consent = !_consent),
          child: Row(
            children: [
              Checkbox(
                value: _consent,
                visualDensity: VisualDensity.compact,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                onChanged: _loading
                    ? null
                    : (value) => setState(() => _consent = value ?? false),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text(
                    'I agree to send this URL to the Drusti AI backend '
                    'for analysis.',
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.3,
                      color: p.secondaryText,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (_message != null) ...[
          const SizedBox(height: 8),
          ErrorBanner(_message!),
        ],
      ],
    );
  }
}

// ------------------------------------------------------------
// Feedback card: goes straight to the Report a mistake screen
// ------------------------------------------------------------

class _FeedbackCard extends StatelessWidget {
  const _FeedbackCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return _Pressable(
      onTap: onTap,
      pressedScale: 0.98,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: p.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: p.border),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFDC2626).withValues(alpha: 0.12),
              ),
              child: const Icon(Icons.flag, size: 22, color: Color(0xFFDC2626)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Report a mistake',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: p.heading,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Wrong result or missed scam? Tell us.',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: p.secondaryText),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: p.secondaryText),
          ],
        ),
      ),
    );
  }
}
