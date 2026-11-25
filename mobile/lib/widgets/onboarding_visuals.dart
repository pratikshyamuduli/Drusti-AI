import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';
import '../theme/app_theme.dart';

/// Maps [t] from the range [a]..[b] onto 0..1 (clamped).
double animSeg(double t, double a, double b) {
  if (b <= a) return t >= b ? 1.0 : 0.0;
  return ((t - a) / (b - a)).clamp(0.0, 1.0).toDouble();
}

/// A short bump (0..1..0) centred on [center].
double _pulse(double t, double center, [double width = 0.1]) {
  final d = (t - center).abs();
  return d >= width ? 0.0 : 1.0 - d / width;
}

/// Fades, slides and scales its child in while [entrance] runs from
/// [start] to [end] (both are positions between 0 and 1).
class Reveal extends StatelessWidget {
  const Reveal({
    super.key,
    required this.entrance,
    required this.start,
    required this.end,
    required this.child,
    this.dx = 0,
    this.dy = 24,
    this.scaleFrom = 1.0,
    this.curve = Curves.easeOutCubic,
  });

  final Animation<double> entrance;
  final double start;
  final double end;
  final Widget child;
  final double dx;
  final double dy;
  final double scaleFrom;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: entrance,
      child: child,
      builder: (context, child) {
        final raw = animSeg(entrance.value, start, end);
        final eased = curve.transform(raw);

        return Opacity(
          opacity: Curves.easeOut.transform(raw),
          child: Transform.translate(
            offset: Offset(dx * (1 - eased), dy * (1 - eased)),
            child: Transform.scale(
              scale: scaleFrom + (1 - scaleFrom) * eased,
              child: child,
            ),
          ),
        );
      },
    );
  }
}

class _VisualCard extends StatelessWidget {
  const _VisualCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: p.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: p.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _ExampleTag extends StatelessWidget {
  const _ExampleTag();

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: p.secondaryButton,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        'EXAMPLE',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
          color: p.onSecondaryButton,
        ),
      ),
    );
  }
}

class _LineItem extends StatelessWidget {
  const _LineItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subtitle,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 22, color: iconColor),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: p.heading,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: TextStyle(fontSize: 14, color: p.secondaryText),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
// 1. Evidence: floating card, orbiting discs, scanner sweep
// ------------------------------------------------------------

class _OrbitDisc extends StatelessWidget {
  const _OrbitDisc({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: p.card,
        border: Border.all(color: p.accent, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Icon(icon, size: 20, color: p.accent),
    );
  }
}

class EvidenceVisual extends StatelessWidget {
  const EvidenceVisual({super.key, required this.entrance, required this.loop});

  final Animation<double> entrance;
  final Animation<double> loop;

  static const _orbitIcons = [
    Icons.qr_code_scanner,
    Icons.link,
    Icons.sms_outlined,
    Icons.mail_outline,
  ];

  Widget _card(BuildContext context, double t) {
    final p = AppPalette.of(context);
    final pulse = 0.5 + 0.5 * math.sin(t * 4 * math.pi);

    return _VisualCard(
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _ExampleTag(),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: RiskColors.medium.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: RiskColors.medium.withValues(
                      alpha: 0.55 + 0.45 * pulse,
                    ),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      color: RiskColors.medium,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Medium concern — suspicious indicators observed',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: p.heading,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Reveal(
                entrance: entrance,
                start: 0.45,
                end: 0.7,
                dx: 40,
                dy: 0,
                child: const _LineItem(
                  icon: Icons.priority_high_rounded,
                  iconColor: RiskColors.medium,
                  title: 'Urgent pressure to act now',
                ),
              ),
              Reveal(
                entrance: entrance,
                start: 0.55,
                end: 0.8,
                dx: 40,
                dy: 0,
                child: const _LineItem(
                  icon: Icons.key_outlined,
                  iconColor: RiskColors.medium,
                  title: 'Asks for an OTP or PIN',
                ),
              ),
              Reveal(
                entrance: entrance,
                start: 0.65,
                end: 0.9,
                dx: 40,
                dy: 0,
                child: _LineItem(
                  icon: Icons.help_outline,
                  iconColor: p.secondaryText,
                  title: 'Cannot verify',
                  subtitle: 'Who actually sent this message',
                ),
              ),
            ],
          ),
          // Scanner line sweeping down the card.
          Positioned.fill(
            child: IgnorePointer(
              child: Align(
                alignment: Alignment(0, -1 + 2 * ((t * 1.5) % 1.0)),
                child: Container(
                  height: 2,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        p.accent.withValues(alpha: 0.8),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 360,
      child: AnimatedBuilder(
        animation: loop,
        builder: (context, _) {
          final t = loop.value;
          final bob = math.sin(t * 2 * math.pi) * 6;

          final children = <Widget>[
            Center(
              child: Transform.translate(
                offset: Offset(0, bob),
                child: SizedBox(width: 250, child: _card(context, t)),
              ),
            ),
          ];

          for (var i = 0; i < _orbitIcons.length; i++) {
            final angle = t * 2 * math.pi + i * (math.pi / 2);
            final dx = math.cos(angle) * 128;
            final dy = math.sin(angle) * 150;
            final depth = 0.88 + 0.12 * math.sin(angle);

            children.add(
              Center(
                child: Transform.translate(
                  offset: Offset(dx, dy),
                  child: Transform.scale(
                    scale: depth,
                    child: _OrbitDisc(icon: _orbitIcons[i]),
                  ),
                ),
              ),
            );
          }

          return Stack(children: children);
        },
      ),
    );
  }
}

// ------------------------------------------------------------
// 2. Verify: sources slide in, then each one gets "clicked" and ticked
// ------------------------------------------------------------

class _CheckPainter extends CustomPainter {
  _CheckPainter({required this.fill, required this.tick, required this.ring});

  final double fill; // 0 = black circle, 1 = green circle
  final double tick; // 0..1 how much of the tick is drawn
  final double ring; // 0..1 ripple progress (0 or 1 = not drawn)

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;

    // Soft ripple after the "click".
    if (ring > 0 && ring < 1) {
      canvas.drawCircle(
        center,
        radius + 10 * ring,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = RiskColors.low.withValues(alpha: (1 - ring) * 0.5),
      );
    }

    // Circle: black first, then green.
    canvas.drawCircle(
      center,
      radius,
      Paint()..color = Color.lerp(Colors.black, RiskColors.low, fill)!,
    );

    // Faint rim so the black circle is visible on any background.
    if (fill < 1) {
      canvas.drawCircle(
        center,
        radius - 0.5,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = Colors.white.withValues(alpha: 0.25 * (1 - fill)),
      );
    }

    // White tick, drawn progressively.
    if (tick > 0) {
      final path = Path()
        ..moveTo(size.width * 0.27, size.height * 0.52)
        ..lineTo(size.width * 0.44, size.height * 0.68)
        ..lineTo(size.width * 0.74, size.height * 0.36);

      final metric = path.computeMetrics().first;

      canvas.drawPath(
        metric.extractPath(0, metric.length * tick),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.6
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = Colors.white,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _CheckPainter oldDelegate) =>
      oldDelegate.fill != fill ||
      oldDelegate.tick != tick ||
      oldDelegate.ring != ring;
}

/// A black circle that gets "tapped" and turns into a ticked green circle
/// while [entrance] runs from [start] to [end].
class _ClickCheck extends StatelessWidget {
  const _ClickCheck({
    required this.entrance,
    required this.start,
    required this.end,
  });

  final Animation<double> entrance;
  final double start;
  final double end;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: entrance,
      builder: (context, _) {
        // The tick must finish before the entrance animation ends, even
        // if [end] was set past 1.0.
        final raw = animSeg(entrance.value, start, end > 1.0 ? 1.0 : end);

        // Press in, pop out, settle.
        double scale;
        if (raw < 0.25) {
          scale = 1 - 0.18 * (raw / 0.25);
        } else if (raw < 0.55) {
          scale = 0.82 + 0.30 * Curves.easeOut.transform((raw - 0.25) / 0.3);
        } else {
          scale = 1.12 - 0.12 * Curves.easeInOut.transform((raw - 0.55) / 0.45);
        }

        return Transform.scale(
          scale: scale,
          child: SizedBox(
            width: 24,
            height: 24,
            child: CustomPaint(
              painter: _CheckPainter(
                fill: animSeg(raw, 0.25, 0.5),
                tick: Curves.easeOut.transform(animSeg(raw, 0.4, 0.85)),
                ring: animSeg(raw, 0.3, 0.7),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SourceRow extends StatelessWidget {
  const _SourceRow({
    required this.title,
    required this.subtitle,
    required this.entrance,
    required this.checkStart,
    required this.checkEnd,
  });

  final String title;
  final String subtitle;
  final Animation<double> entrance;
  final double checkStart;
  final double checkEnd;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(Icons.open_in_new, color: p.accent, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: p.heading,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 14, color: p.secondaryText),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _ClickCheck(entrance: entrance, start: checkStart, end: checkEnd),
        ],
      ),
    );
  }
}

class VerifyVisual extends StatelessWidget {
  const VerifyVisual({super.key, required this.entrance, required this.loop});

  final Animation<double> entrance;
  final Animation<double> loop;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return AnimatedBuilder(
      animation: loop,
      builder: (context, _) {
        final t = loop.value;

        return _VisualCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Transform.scale(
                    scale: 1 + 0.15 * _pulse(t, 0.1, 0.12),
                    child: Icon(Icons.verified_outlined, color: p.accent),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Official sources',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: p.heading,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Reveal(
                entrance: entrance,
                start: 0.35,
                end: 0.65,
                dx: 80,
                dy: 0,
                child: _SourceRow(
                  title: 'Cyber Crime Reporting Portal',
                  subtitle: 'cybercrime.gov.in',
                  entrance: entrance,
                  checkStart: 0.75,
                  checkEnd: 0.93,
                ),
              ),
              Reveal(
                entrance: entrance,
                start: 0.5,
                end: 0.8,
                dx: 80,
                dy: 0,
                child: _SourceRow(
                  title: 'RBI Complaint Management System',
                  subtitle: 'Curated by Drusti AI',
                  entrance: entrance,
                  checkStart: 0.87,
                  checkEnd: 1.05,
                ),
              ),
              Divider(color: p.border, height: 20),
              Reveal(
                entrance: entrance,
                start: 0.65,
                end: 0.95,
                dx: 80,
                dy: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.block, size: 22, color: p.secondaryText),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Links inside the message',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: p.heading,
                              ),
                            ),
                            Text(
                              'Never used for verification',
                              style: TextStyle(
                                fontSize: 14,
                                color: p.secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _NodeChip extends StatelessWidget {
  const _NodeChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      width: 104,
      height: 44,
      decoration: BoxDecoration(
        color: p.card,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: p.accent, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: p.accent),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: p.heading,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoutePainter extends CustomPainter {
  _RoutePainter({
    required this.loop,
    required this.accent,
    required this.grid,
    required this.dotRing,
  }) : super(repaint: loop);

  final Animation<double> loop;
  final Color accent;
  final Color grid;
  final Color dotRing;

  Offset _start(Size s) => Offset(s.width * 0.2, s.height * 0.78);
  Offset _end(Size s) => Offset(s.width * 0.8, s.height * 0.22);

  Path _route(Size s) {
    final a = _start(s);
    final b = _end(s);

    return Path()
      ..moveTo(a.dx, a.dy)
      ..cubicTo(
        s.width * 0.2,
        s.height * 0.2,
        s.width * 0.8,
        s.height * 0.8,
        b.dx,
        b.dy,
      );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final t = loop.value;

    // Map-style grid.
    final gridPaint = Paint()
      ..color = grid
      ..strokeWidth = 1;
    for (double x = 0; x <= size.width; x += 28) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y <= size.height; y += 28) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final path = _route(size);
    final metric = path.computeMetrics().first;

    // Faint full route.
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..color = accent.withValues(alpha: 0.25),
    );

    // Travelled part of the route.
    final progress = Curves.easeInOut.transform(animSeg(t, 0.08, 0.62));

    if (progress > 0) {
      canvas.drawPath(
        metric.extractPath(0, metric.length * progress),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4
          ..strokeCap = StrokeCap.round
          ..color = accent,
      );

      final tangent = metric.getTangentForOffset(metric.length * progress);

      if (tangent != null) {
        canvas.drawCircle(tangent.position, 11, Paint()..color = dotRing);
        canvas.drawCircle(tangent.position, 7, Paint()..color = accent);
      }
    }

    // Pulse rings on the two nodes.
    final ring = (t * 2) % 1.0;
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = accent.withValues(alpha: (1 - ring) * 0.35);
    canvas.drawCircle(_start(size), 22 + 26 * ring, ringPaint);
    canvas.drawCircle(_end(size), 22 + 26 * ring, ringPaint);
  }

  @override
  bool shouldRepaint(covariant _RoutePainter oldDelegate) =>
      oldDelegate.accent != accent ||
      oldDelegate.grid != grid ||
      oldDelegate.dotRing != dotRing;
}

class CrossChannelVisual extends StatelessWidget {
  const CrossChannelVisual({
    super.key,
    required this.entrance,
    required this.loop,
  });

  final Animation<double> entrance;
  final Animation<double> loop;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return _VisualCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _ExampleTag(),
          const SizedBox(height: 10),
          SizedBox(
            height: 210,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: DecoratedBox(
                decoration: BoxDecoration(color: p.background),
                child: LayoutBuilder(
                  builder: (context, box) {
                    final w = box.maxWidth;
                    final h = box.maxHeight;

                    return Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(
                            painter: _RoutePainter(
                              loop: loop,
                              accent: p.accent,
                              grid: p.border.withValues(alpha: 0.7),
                              dotRing: p.card,
                            ),
                          ),
                        ),
                        Positioned(
                          left: w * 0.2 - 52,
                          top: h * 0.78 - 22,
                          child: const _NodeChip(
                            icon: Icons.qr_code_scanner,
                            label: 'QR scan',
                          ),
                        ),
                        Positioned(
                          left: w * 0.8 - 52,
                          top: h * 0.22 - 22,
                          child: const _NodeChip(
                            icon: Icons.link,
                            label: 'Link check',
                          ),
                        ),
                        Positioned(
                          right: 8,
                          bottom: 8,
                          child: AnimatedBuilder(
                            animation: loop,
                            builder: (context, child) {
                              final raw = animSeg(loop.value, 0.64, 0.76);
                              final scale = Curves.easeOutBack.transform(raw);

                              return Opacity(
                                opacity: raw.clamp(0.0, 1.0).toDouble(),
                                child: Transform.scale(
                                  scale: scale,
                                  child: child,
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: p.secondaryButton,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.check_circle,
                                    size: 18,
                                    color: RiskColors.low,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'Same host',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: p.onSecondaryButton,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Reveal(
            entrance: entrance,
            start: 0.6,
            end: 1.0,
            dy: 16,
            child: _LineItem(
              icon: Icons.memory_outlined,
              iconColor: p.accent,
              title: 'Same exact host in both',
              subtitle: 'Kept in memory only, with your permission',
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
// 4. Control: radar ripples and rows sliding in
// ------------------------------------------------------------

class _RipplePainter extends CustomPainter {
  _RipplePainter({required this.loop, required this.color})
    : super(repaint: loop);

  final Animation<double> loop;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);

    for (var i = 0; i < 3; i++) {
      final phase = (loop.value * 2 + i / 3) % 1.0;

      canvas.drawCircle(
        center,
        32 + 56 * phase,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = color.withValues(alpha: (1 - phase) * 0.4),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RipplePainter oldDelegate) =>
      oldDelegate.color != color;
}

class ControlVisual extends StatelessWidget {
  const ControlVisual({super.key, required this.entrance, required this.loop});

  final Animation<double> entrance;
  final Animation<double> loop;

  Widget _check(double t, double center) {
    return Transform.scale(
      scale: 1 + 0.3 * _pulse(t, center, 0.1),
      child: const Icon(Icons.check_circle, color: RiskColors.low, size: 22),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Column(
      children: [
        Reveal(
          entrance: entrance,
          start: 0.0,
          end: 0.5,
          dy: 0,
          scaleFrom: 0.6,
          curve: Curves.easeOutBack,
          child: SizedBox(
            height: 150,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _RipplePainter(loop: loop, color: p.accent),
                  ),
                ),
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: p.primaryButton,
                  ),
                  child: Icon(
                    Icons.shield_outlined,
                    size: 34,
                    color: p.onPrimaryButton,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        AnimatedBuilder(
          animation: loop,
          builder: (context, _) {
            final t = loop.value;

            return _VisualCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Reveal(
                    entrance: entrance,
                    start: 0.3,
                    end: 0.6,
                    dx: 60,
                    dy: 0,
                    child: Row(
                      children: [
                        Expanded(
                          child: _LineItem(
                            icon: Icons.qr_code_scanner,
                            iconColor: p.accent,
                            title: 'QR codes never open on their own',
                          ),
                        ),
                        _check(t, 0.2),
                      ],
                    ),
                  ),
                  Reveal(
                    entrance: entrance,
                    start: 0.45,
                    end: 0.75,
                    dx: 60,
                    dy: 0,
                    child: Row(
                      children: [
                        Expanded(
                          child: _LineItem(
                            icon: Icons.history_outlined,
                            iconColor: p.accent,
                            title: 'Domain matching',
                            subtitle: 'Off until you allow it',
                          ),
                        ),
                        IgnorePointer(
                          child: Switch(value: false, onChanged: (_) {}),
                        ),
                      ],
                    ),
                  ),
                  Reveal(
                    entrance: entrance,
                    start: 0.6,
                    end: 0.9,
                    dx: 60,
                    dy: 0,
                    child: Row(
                      children: [
                        Expanded(
                          child: _LineItem(
                            icon: Icons.shield_outlined,
                            iconColor: p.accent,
                            title: 'Nothing is sent until you agree',
                          ),
                        ),
                        _check(t, 0.5),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
