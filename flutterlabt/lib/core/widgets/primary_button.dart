import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

/// A reusable primary action button used across the app.
///
/// Example:
/// ```dart
/// PrimaryButton(
///   label: 'Scan QR Code',
///   icon: Icons.qr_code,
///   onPressed: () {},
/// )
///
/// PrimaryButton(
///   label: 'Submit Check-in',
///   onPressed: () {},
/// )
/// ```
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  static const double _buttonHeight = 48;
  static const double _buttonRadius = 12;
  static const double _buttonElevation = 2;

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final labelStyle = theme.textTheme.bodyLarge?.copyWith(
      color: colorScheme.onPrimary,
      fontWeight: FontWeight.w600,
    );

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, _buttonHeight),
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: _buttonElevation,
          textStyle: labelStyle,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_buttonRadius),
          ),
        ),
        child: icon == null
            ? Text(label, style: labelStyle)
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon),
                  const SizedBox(width: Spacing.sm),
                  Text(label, style: labelStyle),
                ],
              ),
      ),
    );
  }
}