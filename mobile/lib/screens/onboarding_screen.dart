import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';
import '../widgets/check_ui.dart' show LanguageToggleButton;

import '../theme/app_theme.dart';
import '../widgets/drusti_logo.dart';
import '../widgets/onboarding_visuals.dart';
import '../widgets/pill_arrow_button.dart';
import '../widgets/theme_mode_selector.dart';

typedef _VisualBuilder = Widget Function(
  Animation<double> entrance,
  Animation<double> loop,
);

class _IntroPage {
  const _IntroPage({
    required this.marker,
    required this.title,
    required this.body,
    required this.accent,
    required this.visualBuilder,
  });

  final String marker;
  final String title;
  final String body;
  final Color accent;
  final _VisualBuilder visualBuilder;
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onFinished});

  final VoidCallback onFinished;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  // Dark-mode background for all four feature cards.
  static const _darkCardsBackground = Color(0xFF001C2B);

  static final _pages = <_IntroPage>[
    _IntroPage(
      marker: '01 · EVIDENCE',
      title: 'See the evidence, not a guess.',
      body:
          'Drusti AI shows the warning signs it observed and what it cannot '
          'verify. When it is unsure, it says "Unable to assess" — never '
          '"Safe".',
      accent: AppColors.turquoise,
      visualBuilder: (entrance, loop) =>
          EvidenceVisual(entrance: entrance, loop: loop),
    ),
    _IntroPage(
      marker: '02 · VERIFY',
      title: 'Verify through official sources.',
      body:
          'Reporting and complaint links come from a curated directory — '
          'never from the message you received.',
      accent: AppColors.cyan,
      visualBuilder: (entrance, loop) =>
          VerifyVisual(entrance: entrance, loop: loop),
    ),
    _IntroPage(
      marker: '03 · CONNECT',
      title: 'Connect the dots across channels.',
      body:
          'With your permission, Drusti AI notices when the exact same '
          'website host appears in both a QR scan and a link check. It is '
          'kept in memory only and cleared when you sign out.',
      accent: AppColors.emerald,
      visualBuilder: (entrance, loop) =>
          CrossChannelVisual(entrance: entrance, loop: loop),
    ),
    _IntroPage(
      marker: '04 · CONTROL',
      title: 'You stay in control.',
      body:
          'QR codes never open on their own. Nothing is sent for analysis '
          'until you agree, and matching stays off until you switch it on.',
      accent: AppColors.turquoise,
      visualBuilder: (entrance, loop) =>
          ControlVisual(entrance: entrance, loop: loop),
    ),
  ];

  final _controller = PageController();
  late final AnimationController _loop;
  int _index = 0;

  bool get _isLast => _index == _pages.length - 1;

  @override
  void initState() {
    super.initState();

    // One shared clock for all the looping motion (floating, orbiting,
    // route dot, ripples).
    _loop = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _loop.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_isLast) {
      widget.onFinished();
      return;
    }

    _controller.nextPage(
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  void _previous() {
    if (_index == 0) return;

    _controller.previousPage(
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final page = _pages[_index];

    return PopScope(
      // On the first card the system Back button leaves the app as usual.
      // On later cards it goes back one card.
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _previous();
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 450),
        color: isDark
            ? _darkCardsBackground
            : Color.alphaBlend(
                page.accent.withValues(alpha: 0.12),
                p.background,
              ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 8, 0),
                  child: Row(
                    children: [
                      const DrustiLogo(size: 36),
                      const SizedBox(width: 8),
                      Text(
                        'Drusti AI',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: p.heading,
                        ),
                      ),
                      const Spacer(),
                      const LanguageToggleButton(),
                      const ThemeToggleButton(),
                      if (!_isLast)
                        TextButton(
                          onPressed: widget.onFinished,
                          style: TextButton.styleFrom(
                            foregroundColor: p.secondaryText,
                          ),
                          child: const Text('Skip'),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _controller,
                    onPageChanged: (i) => setState(() => _index = i),
                    children: [
                      for (var i = 0; i < _pages.length; i++)
                        _PageContent(
                          page: _pages[i],
                          index: i,
                          pageController: _controller,
                          loop: _loop,
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (var i = 0; i < _pages.length; i++)
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              height: 8,
                              width: i == _index ? 28 : 8,
                              decoration: BoxDecoration(
                                color: i == _index
                                    ? p.primaryButton
                                    : p.secondaryText.withValues(alpha: 0.35),
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          if (_index > 0) ...[
                            OutlinedButton(
                              onPressed: _previous,
                              style: OutlinedButton.styleFrom(
                                fixedSize: const Size(56, 56),
                                minimumSize: const Size(56, 56),
                                padding: EdgeInsets.zero,
                                shape: const CircleBorder(),
                              ),
                              child: Icon(
                                Icons.arrow_back,
                                semanticLabel: context.tr('Previous card'),
                              ),
                            ),
                            const SizedBox(width: 12),
                          ],
                          Expanded(
                            child: PillArrowButton(
                              label: _isLast ? 'Get started' : 'Next',
                              onPressed: _next,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PageContent extends StatefulWidget {
  const _PageContent({
    required this.page,
    required this.index,
    required this.pageController,
    required this.loop,
  });

  final _IntroPage page;
  final int index;
  final PageController pageController;
  final Animation<double> loop;

  @override
  State<_PageContent> createState() => _PageContentState();
}

class _PageContentState extends State<_PageContent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entrance;
  bool _shown = false;

  double _currentPage() {
    final c = widget.pageController;

    if (c.hasClients && c.position.haveDimensions) {
      return c.page ?? c.initialPage.toDouble();
    }

    return c.initialPage.toDouble();
  }

  void _onScroll() {
    final distance = (_currentPage() - widget.index).abs();

    if (distance < 0.98 && !_shown) {
      // The card has started to arrive: play the entrance.
      _shown = true;
      _entrance.forward(from: 0);
    } else if (distance >= 1.0 && _shown) {
      // Fully off screen: get ready to play again next time.
      _shown = false;
      _entrance.value = 0;
    }
  }

  @override
  void initState() {
    super.initState();

    _entrance = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    widget.pageController.addListener(_onScroll);

    if ((_currentPage() - widget.index).abs() < 0.98) {
      _shown = true;
      _entrance.forward();
    }
  }

  @override
  void dispose() {
    widget.pageController.removeListener(_onScroll);
    _entrance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final page = widget.page;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Reveal(
            entrance: _entrance,
            start: 0.0,
            end: 0.35,
            dy: 14,
            child: Text(
              page.marker,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.6,
                color: p.accent,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Reveal(
            entrance: _entrance,
            start: 0.08,
            end: 0.5,
            dy: 28,
            child: Text(
              page.title,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                height: 1.15,
                color: p.heading,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Reveal(
            entrance: _entrance,
            start: 0.18,
            end: 0.6,
            dy: 24,
            child: Text(
              page.body,
              style: TextStyle(
                fontSize: 16,
                height: 1.45,
                color: p.secondaryText,
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Parallax: the visual travels faster than the page while swiping.
          AnimatedBuilder(
            animation: widget.pageController,
            child: Reveal(
              entrance: _entrance,
              start: 0.25,
              end: 0.85,
              dy: 40,
              scaleFrom: 0.94,
              curve: Curves.easeOutBack,
              child: page.visualBuilder(_entrance, widget.loop),
            ),
            builder: (context, child) {
              final delta = _currentPage() - widget.index;

              return Transform.translate(
                offset: Offset(delta * width * 0.35, 0),
                child: child,
              );
            },
          ),
        ],
      ),
    );
  }
}
