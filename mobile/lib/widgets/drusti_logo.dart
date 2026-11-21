import 'package:flutter/material.dart';

class DrustiLogo extends StatelessWidget {
  const DrustiLogo({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      semanticLabel: 'Drusti AI logo',
      errorBuilder: (context, error, stackTrace) {
        debugPrint('DrustiLogo failed to load assets/images/logo.png: $error');

        return Icon(
          Icons.shield_outlined,
          size: size,
          color: Theme.of(context).colorScheme.primary,
        );
      },
    );
  }
}
