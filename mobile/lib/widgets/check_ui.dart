import '../services/language_settings.dart';

import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';

import '../theme/app_theme.dart';

/// Fades and slides its child up when it first appears.
class RiseIn extends StatelessWidget {
  const RiseIn({super.key, required this.child, this.delayMs = 0});

  final Widget child;
  final int delayMs;

  @override
  Widget build(BuildContext context) {
    final total = 500 + delayMs;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(delayMs / total, 1.0, curve: Curves.easeOutCubic),
      child: child,
      builder: (context, t, child) {
        return Opacity(
          opacity: t.clamp(0.0, 1.0).toDouble(),
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - t)),
            child: child,
          ),
        );
      },
    );
  }
}

/// Icon circle + title + one short line, used at the top of each tab.
class CheckHeader extends StatelessWidget {
  const CheckHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: p.secondaryButton,
            border: Border.all(color: p.accent.withValues(alpha: 0.35)),
          ),
          child: Icon(icon, size: 30, color: p.accent),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            height: 1.1,
            color: p.heading,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(fontSize: 16, height: 1.35, color: p.secondaryText),
        ),
      ],
    );
  }
}

/// Tappable consent row that highlights when ticked.
class ConsentTile extends StatelessWidget {
  const ConsentTile({
    super.key,
    required this.value,
    required this.onChanged,
    required this.text,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String text;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final handler = onChanged;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: handler == null ? null : () => handler(!value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.fromLTRB(8, 10, 14, 10),
          decoration: BoxDecoration(
            color: p.card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: p.border),
          ),
          child: Row(
            children: [
              Checkbox(
                value: value,
                onChanged: handler == null
                    ? null
                    : (checked) => handler(checked ?? false),
              ),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(fontSize: 15, height: 1.3, color: p.heading),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Full-width primary button with a built-in loading state.
class AnalyzeButton extends StatelessWidget {
  const AnalyzeButton({
    super.key,
    required this.label,
    required this.icon,
    required this.loading,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final bool loading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: loading ? null : onPressed,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (loading)
              SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: p.onPrimaryButton,
                ),
              )
            else
              Icon(icon),
            const SizedBox(width: 10),
            Text(loading ? 'Analyzing…' : label),
          ],
        ),
      ),
    );
  }
}

/// Soft red box for error messages.
class ErrorBanner extends StatelessWidget {
  const ErrorBanner(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final error = Theme.of(context).colorScheme.error;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: error.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: error.withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_outline, color: error, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(fontSize: 15, height: 1.3, color: p.heading),
            ),
          ),
        ],
      ),
    );
  }
}

/// Small grey note with an info icon.
class InfoNote extends StatelessWidget {
  const InfoNote(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline, size: 18, color: p.secondaryText),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              height: 1.35,
              color: p.secondaryText,
            ),
          ),
        ),
      ],
    );
  }
}

/// Small language switch for screens shown before sign-in.
class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: LanguageSettings.instance,
      builder: (context, _) {
        final isOdia = LanguageSettings.instance.isOdia;

        return TextButton.icon(
          onPressed: () => LanguageSettings.instance.setOdia(!isOdia),
          icon: const Icon(Icons.translate, size: 18),
          label: Text(isOdia ? 'English' : 'ଓଡ଼ିଆ'),
        );
      },
    );
  }
}

/// Page shell for screens opened from Settings: back arrow, tab-style header,
/// then the content rising in one by one.
class SubPage extends StatelessWidget {
  const SubPage({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.children,
    this.gap = 14,
    this.headerGap = 16,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final List<Widget> children;
  final double gap;
  final double headerGap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        titleSpacing: 0,
        title: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w900,
            color: p.heading,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: p.secondaryButton,
                border: Border.all(color: p.accent.withValues(alpha: 0.35)),
              ),
              child: Icon(icon, size: 22, color: p.accent),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          children: [
            RiseIn(
              child: Text(
                subtitle,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.35,
                  color: p.secondaryText,
                ),
              ),
            ),
            SizedBox(height: headerGap),
            for (var i = 0; i < children.length; i++) ...[
              RiseIn(delayMs: 60 + i * 50, child: children[i]),
              SizedBox(height: gap),
            ],
          ],
        ),
      ),
    );
  }
}

/// Rounded card matching the tabs.
class SoftCard extends StatelessWidget {
  const SoftCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      padding: padding,
      decoration: BoxDecoration(
        color: p.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: p.border),
      ),
      child: child,
    );
  }
}

/// Small uppercase label above a block, like the Settings groups.
class LabeledSection extends StatelessWidget {
  const LabeledSection({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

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
        child,
      ],
    );
  }
}

/// A tappable row with an icon circle, used inside a TileGroup.
class ActionTile extends StatelessWidget {
  const ActionTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final IconData? trailing;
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
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.3,
                        color: p.secondaryText,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) Icon(trailing, color: p.accent, size: 22),
          ],
        ),
      ),
    );
  }
}

/// Several ActionTiles in one card with dividers.
class TileGroup extends StatelessWidget {
  const TileGroup({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return SoftCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Divider(height: 1, thickness: 1, indent: 70, color: p.border),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// Small "X" that clears one text box. Only visible while the box has text.
class ClearButton extends StatelessWidget {
  const ClearButton({
    super.key,
    required this.controller,
    this.enabled = true,
    this.onCleared,
  });

  final TextEditingController controller;
  final bool enabled;
  final VoidCallback? onCleared;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        if (value.text.isEmpty) return const SizedBox.shrink();
        return IconButton(
          tooltip: 'Clear',
          visualDensity: VisualDensity.compact,
          icon: const Icon(Icons.close_rounded, size: 20),
          onPressed: enabled
              ? () {
                  controller.clear();
                  onCleared?.call();
                }
              : null,
        );
      },
    );
  }
}
