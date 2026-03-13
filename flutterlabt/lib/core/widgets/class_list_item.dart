import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import 'app_text.dart';
import 'primary_button.dart';

/// A class card with actions for check-in and check-out.
///
/// Example:
/// ```dart
/// ClassListItem(
///   className: 'Software Architecture',
///   instructor: 'Dr. Ananda',
///   onCheckIn: () {},
///   onCheckOut: () {},
/// )
/// ```
class ClassListItem extends StatelessWidget {
  const ClassListItem({
    super.key,
    required this.className,
    required this.instructor,
    required this.onCheckIn,
    required this.onCheckOut,
  });

  static const double _radius = 16;
  static const double _contentGap = Spacing.sm + Spacing.xs;

  final String className;
  final String instructor;
  final VoidCallback onCheckIn;
  final VoidCallback onCheckOut;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(_radius),
        ),
        child: Padding(
          padding: const EdgeInsets.all(Spacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: className,
                variant: AppTextVariant.headingMedium,
                maxLines: 1,
              ),
              const SizedBox(height: Spacing.xs),
              AppText(
                text: instructor,
                variant: AppTextVariant.bodySmall,
                maxLines: 1,
              ),
              const SizedBox(height: _contentGap),
              Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      label: 'Check-in',
                      icon: Icons.login,
                      onPressed: onCheckIn,
                    ),
                  ),
                  const SizedBox(width: _contentGap),
                  Expanded(
                    child: PrimaryButton(
                      label: 'Check-out',
                      icon: Icons.logout,
                      onPressed: onCheckOut,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
