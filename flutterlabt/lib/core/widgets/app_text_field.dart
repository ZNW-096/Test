import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import 'app_text.dart';

/// A reusable text field with a visible label above the input.
///
/// The input styling comes from the active theme's [InputDecorationTheme].
///
/// Example labels:
/// - What did you learn today (short text)
/// - Feedback about the class or the instructor
/// - What topic was covered in the previous class
/// - What topic do you expect to learn today
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.maxLines = 1,
  });

  final String label;
  final String? hint;
  final TextEditingController controller;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final isMultiline = maxLines == null || (maxLines ?? 1) > 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          text: label,
          variant: AppTextVariant.labelText,
        ),
        const SizedBox(height: Spacing.sm),
        Semantics(
          label: label,
          hint: hint,
          textField: true,
          multiline: isMultiline,
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            keyboardType: isMultiline ? TextInputType.multiline : TextInputType.text,
            textInputAction: isMultiline ? TextInputAction.newline : TextInputAction.done,
            decoration: InputDecoration(
              hintText: hint,
            ),
          ),
        ),
      ],
    );
  }
}