import 'dart:async';
import 'dart:math' as math;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';

import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';
import 'drusti_logo.dart';
import 'notification_protection_note.dart';
import 'theme_mode_selector.dart';

/// The Home tab: greeting, quick actions, tips and official help.
///
/// [onOpenTab] switches the bottom navigation tab
/// (1 = Link, 2 = QR, 3 = Email).
class HomeDashboard extends StatelessWidget {
  const HomeDashboard({
    super.key,
    required this.onSafety,
    required this.onOpenTab,
  });

  final VoidCallback onSafety;
  final ValueChanged<int> onOpenTab;

  String _greeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) return 'GOOD MORNING';
    if (hour < 17) return 'GOOD AFTERNOON';
    return 'GOOD EVENING';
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
              const DrustiLogo(size: 44),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DRUSTI AI',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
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
              const ThemeToggleButton(),
            ],
          ),
        ),
        const SizedBox(height: 22),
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
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.6,
                  color: p.secondaryText,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'What should we check for you?',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  height: 1.1,
                  color: p.heading,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _Rise(delayMs: 120, child: _SearchBar(onTap: () => onOpenTab(1))),
        const SizedBox(height: 28),
        const _Rise(child: _SectionTitle('Safety tips')),
        const SizedBox(height: 12),
        const _Rise(child: _TipsCarousel()),
        const SizedBox(height: 28),
        const _Rise(child: _SectionTitle('Quick checks')),
        const SizedBox(height: 12),
        _Rise(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _QuickChip(
                  icon: Icons.link,
                  label: 'Link',
                  onTap: () => onOpenTab(1),
                ),
                _QuickChip(
                  icon: Icons.qr_code_scanner,
                  label: 'QR',
                  onTap: () => onOpenTab(2),
                ),
                _QuickChip(
                  icon: Icons.mail_outline,
                  label: 'Email',
                  onTap: () => onOpenTab(3),
                ),
                _QuickChip(
                  icon: Icons.shield_outlined,
                  label: 'Safety Hub',
                  onTap: onSafety,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 28),
        const _Rise(child: _SectionTitle('Tools', trailing: '3 checks')),
        const SizedBox(height: 12),
        _Rise(
          child: SizedBox(
            height: 200,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _ToolCard(
                  icon: Icons.link,
                  title: 'Link analysis',
                  subtitle: 'Check a suspicious URL',
                  filled: true,
                  onTap: () => onOpenTab(1),
                ),
                const SizedBox(width: 14),
                _ToolCard(
                  icon: Icons.qr_code_scanner,
                  title: 'QR safety',
                  subtitle: 'Review a code before opening it',
                  filled: false,
                  onTap: () => onOpenTab(2),
                ),
                const SizedBox(width: 14),
                _ToolCard(
                  icon: Icons.mail_outline,
                  title: 'Email check',
                  subtitle: 'Paste a message, see the signs',
                  filled: false,
                  onTap: () => onOpenTab(3),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 28),
        _Rise(child: _FeaturedCard(onTap: onSafety)),
        const SizedBox(height: 28),
        const _Rise(
          child: _SectionTitle('Official help', trailing: '3 channels'),
        ),
        const SizedBox(height: 4),
        _Rise(
          child: Text(
            'Opened from the app — never from a link in a message.',
            style: TextStyle(fontSize: 14, color: p.secondaryText),
          ),
        ),
        const SizedBox(height: 12),
        _Rise(
          child: _OfficialCard(
            icon: Icons.policy_outlined,
            title: 'National Cyber Crime Portal',
            subtitle: 'cybercrime.gov.in',
            pill: 'Opens website',
            colors: const [Color(0xFF0F766E), Color(0xFF087E8B)],
            onTap: () => _openOfficial(context, 'https://cybercrime.gov.in/'),
          ),
        ),
        const SizedBox(height: 14),
        _Rise(
          child: _OfficialCard(
            icon: Icons.phone_android,
            title: 'Sanchar Saathi / Chakshu',
            subtitle: 'sancharsaathi.gov.in',
            pill: 'Opens website',
            colors: const [Color(0xFF087E8B), Color(0xFF0B2838)],
            onTap: () =>
                _openOfficial(context, 'https://sancharsaathi.gov.in/'),
          ),
        ),
        const SizedBox(height: 14),
        _Rise(
          child: _OfficialCard(
            icon: Icons.support_agent,
            title: 'Helpline 1930',
            subtitle: 'Urgent financial cyber fraud help in India',
            pill: 'More in Safety Hub',
            colors: const [Color(0xFF065F46), Color(0xFF0F766E)],
            onTap: onSafety,
          ),
        ),
        const SizedBox(height: 24),
        const _Rise(
          child: Text(
            'Never share passwords, OTPs or payment PINs '
            'with anyone claiming to provide security support.',
          ),
        ),
        const SizedBox(height: 12),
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
  const _SectionTitle(this.title, {this.trailing});

  final String title;
  final String? trailing;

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
              fontSize: 20,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
              color: p.heading,
            ),
          ),
        ),
        if (trailing != null)
          Text(
            trailing!,
            style: TextStyle(fontSize: 14, color: p.secondaryText),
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

  final _controller = PageController(viewportFraction: 0.9);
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
          height: 176,
          child: PageView.builder(
            controller: _controller,
            padEnds: false,
            itemCount: _tips.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (context, i) {
              final tip = _tips[i];

              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: tip.colors,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: -8,
                        bottom: -14,
                        child: Icon(
                          tip.icon,
                          size: 96,
                          color: Colors.white.withValues(alpha: 0.14),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tip.marker,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.4,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            tip.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              height: 1.15,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            tip.body,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withValues(alpha: 0.92),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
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
        30 + 32 * phase,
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
  const _FeaturedCard({required this.onTap});

  final VoidCallback onTap;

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

  @override
  Widget build(BuildContext context) {
    return _Pressable(
      onTap: widget.onTap,
      pressedScale: 0.98,
      child: Container(
        height: 190,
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
              right: -6,
              top: 14,
              width: 130,
              height: 130,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: CustomPaint(painter: _RingsPainter(_controller)),
                  ),
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      final bob = math.sin(_controller.value * 2 * math.pi) * 4;

                      return Transform.translate(
                        offset: Offset(0, bob),
                        child: child,
                      );
                    },
                    child: const Icon(
                      Icons.shield_outlined,
                      size: 64,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 110, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                  const Spacer(),
                  const Text(
                    'Verify independently',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 26,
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
