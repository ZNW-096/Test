import 'package:flutter/material.dart';

/// Typography variants used by [AppText].
enum AppTextVariant {
  headingLarge,
  headingMedium,
  bodyLarge,
  bodySmall,
  labelText,
}

/// A reusable text widget that maps app-level typography variants to the
/// active theme's [TextTheme].
///
/// This keeps text styling consistent across screens while still respecting
/// system font scaling and accessibility settings.
///
/// Example:
/// ```dart
/// Column(
///   crossAxisAlignment: CrossAxisAlignment.start,
///   children: const [
///     AppText(
///       text: 'Class Check-in',
///       variant: AppTextVariant.headingLarge,
///     ),
///     SizedBox(height: 8),
///     AppText(
///       text: 'Scan the QR code to record attendance.',
///       variant: AppTextVariant.bodyLarge,
///     ),
///   ],
/// )
/// ```
class AppText extends StatelessWidget {
  const AppText({
    super.key,
    required this.text,
    this.variant = AppTextVariant.bodyLarge,
    this.align,
    this.maxLines,
  });

  final String text;
  final AppTextVariant variant;
  final TextAlign? align;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Text(
      text,
      textAlign: align,
      maxLines: maxLines,
      overflow: maxLines == null ? null : TextOverflow.ellipsis,
      style: _resolveStyle(textTheme),
    );
  }

  TextStyle? _resolveStyle(TextTheme textTheme) {
    switch (variant) {
      case AppTextVariant.headingLarge:
        return textTheme.headlineLarge;
      case AppTextVariant.headingMedium:
        return textTheme.headlineMedium;
      case AppTextVariant.bodyLarge:
        return textTheme.bodyLarge;
      case AppTextVariant.bodySmall:
        return textTheme.bodySmall;
      case AppTextVariant.labelText:
        return textTheme.labelMedium;
    }
  }
}