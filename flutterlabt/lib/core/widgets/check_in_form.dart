import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../theme/app_theme.dart';
import 'app_text.dart';
import 'mood_selector.dart';
import 'primary_button.dart';

/// A reusable form for collecting basic mood feedback before class.
class CheckInForm extends StatefulWidget {
  const CheckInForm({super.key});

  @override
  State<CheckInForm> createState() => _CheckInFormState();
}

class _CheckInFormState extends State<CheckInForm> {
  int? _selectedMood;

  void _handleSubmit() {
    debugPrint('Check-in submitted with mood: ${_selectedMood ?? 'none'}');
  }

  @override
  Widget build(BuildContext context) {
    const formGap = Spacing.md + Spacing.xs;

    return Padding(
      padding: const EdgeInsets.all(Spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AppText(
            text: 'Quick Check-in',
            variant: AppTextVariant.headingMedium,
          ),
          const SizedBox(height: formGap),
          MoodSelector(
            questionText: 'How are you feeling before class?',
            selectedMood: _selectedMood,
            onChanged: (mood) {
              setState(() {
                _selectedMood = mood;
              });
            },
          ),
          const SizedBox(height: formGap),
          PrimaryButton(
            label: 'Submit Check-in',
            icon: LucideIcons.check,
            onPressed: _handleSubmit,
          ),
        ],
      ),
    );
  }
}