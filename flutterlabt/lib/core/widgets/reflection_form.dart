import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../theme/app_theme.dart';
import 'app_text.dart';
import 'app_text_field.dart';
import 'mood_selector.dart';
import 'primary_button.dart';

/// A reusable form for collecting post-class learning reflection.
class ReflectionForm extends StatefulWidget {
  const ReflectionForm({super.key});

  @override
  State<ReflectionForm> createState() => _ReflectionFormState();
}

class _ReflectionFormState extends State<ReflectionForm> {
  final TextEditingController _reflectionController = TextEditingController();
  int? _selectedMood;

  @override
  void dispose() {
    _reflectionController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    debugPrint(
      'Reflection submitted. Mood: ${_selectedMood ?? 'none'}, Reflection: ${_reflectionController.text}',
    );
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
            text: 'Quick Reflection',
            variant: AppTextVariant.headingMedium,
          ),
          const SizedBox(height: formGap),
          MoodSelector(
            questionText: 'How do you feel after today\'s class?',
            selectedMood: _selectedMood,
            onChanged: (mood) {
              setState(() {
                _selectedMood = mood;
              });
            },
          ),
          const SizedBox(height: formGap),
          AppTextField(
            label: 'What did you learn today?',
            hint: 'Share a short reflection about the class',
            controller: _reflectionController,
            maxLines: 4,
          ),
          const SizedBox(height: formGap),
          PrimaryButton(
            label: 'Finish Class',
            icon: LucideIcons.checkCircle,
            onPressed: _handleSubmit,
          ),
        ],
      ),
    );
  }
}