import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter/material.dart' as m show Text;

import 'odia_strings.dart';

/// Tells every widget below it which language is active.
/// Widgets that read it rebuild automatically when it changes.
class LanguageScope extends InheritedWidget {
  const LanguageScope({super.key, required this.isOdia, required super.child});

  final bool isOdia;

  static bool isOdiaOf(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LanguageScope>();
    return scope?.isOdia ?? false;
  }

  @override
  bool updateShouldNotify(LanguageScope oldWidget) =>
      isOdia != oldWidget.isOdia;
}

/// Returns the Odia text when Odia is on and a translation exists.
String translate(BuildContext context, String english) {
  if (!LanguageScope.isOdiaOf(context)) return english;
  return odiaFor(english) ?? english;
}

extension TranslateContext on BuildContext {
  /// Use for strings that are not inside a Text widget (hints, labels).
  String tr(String english) => translate(this, english);
}

/// Drop-in replacement for Flutter's Text that translates itself.
class Text extends StatelessWidget {
  const Text(
    this.data, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.softWrap,
    this.semanticsLabel,
  });

  final String data;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool? softWrap;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final odia = LanguageScope.isOdiaOf(context);

    var effective = style;

    if (odia && effective != null) {
      // Odia letters join together, so extra letter spacing breaks them,
      // and tight line height cuts off the tall letters.
      final h = effective.height;

      effective = effective.copyWith(
        letterSpacing: 0,
        height: h == null ? null : math.max(h, 1.4),
      );
    }

    return m.Text(
      odia ? (odiaFor(data) ?? data) : data,
      style: effective,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
      semanticsLabel: semanticsLabel,
    );
  }
}
