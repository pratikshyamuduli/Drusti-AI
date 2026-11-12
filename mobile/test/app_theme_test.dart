import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mobile/theme/app_theme.dart';

void main() {
  group('Drusti AI theme', () {
    test('brand colors match the design system', () {
      expect(AppColors.deepOcean, const Color(0xFF0B2838));
      expect(AppColors.emerald, const Color(0xFF10B981));
      expect(AppColors.turquoise, const Color(0xFF14B8A6));
      expect(AppColors.cyan, const Color(0xFF22D3EE));
      expect(AppColors.iceMint, const Color(0xFFCCFBF1));
    });

    test('light theme uses light brightness', () {
      expect(AppTheme.light.brightness, Brightness.light);
    });

    test('dark theme uses dark brightness', () {
      expect(AppTheme.dark.brightness, Brightness.dark);
    });

    test('alert color is separate from brand colors', () {
      expect(AppColors.alert, isNot(AppColors.turquoise));
      expect(AppColors.alert, isNot(AppColors.emerald));
    });
  });
}
