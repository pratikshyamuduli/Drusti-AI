import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';

import '../theme/app_theme.dart';

class PillArrowButton extends StatelessWidget {
  const PillArrowButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final enabled = onPressed != null;

    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(56),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.fromLTRB(24, 8, 8, 8),
      ),
      child: Row(
        children: [
          Expanded(child: Text(label, textAlign: TextAlign.center)),
          CircleAvatar(
            radius: 20,
            backgroundColor: enabled ? p.onPrimaryButton : p.border,
            child: Icon(
              Icons.arrow_forward,
              color: enabled ? p.primaryButton : p.secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}
