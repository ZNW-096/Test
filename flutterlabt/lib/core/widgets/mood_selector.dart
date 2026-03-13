import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../theme/app_theme.dart';
import 'app_text.dart';

/// A reusable mood selector for rating mood on a 1-5 scale.
class MoodSelector extends StatelessWidget {
  const MoodSelector({
    super.key,
    required this.onChanged,
    this.selectedMood,
    this.questionText = 'What is your mood before class today?',
  });

  static const double _buttonSize = 48;
  static const double _iconSize = 20;

  final ValueChanged<int> onChanged;
  final int? selectedMood;
  final String questionText;

  static const List<_MoodOption> _moods = [
    _MoodOption(value: 1, icon: LucideIcons.angry, label: 'Very Negative'),
    _MoodOption(value: 2, icon: LucideIcons.frown, label: 'Negative'),
    _MoodOption(value: 3, icon: LucideIcons.meh, label: 'Neutral'),
    _MoodOption(value: 4, icon: LucideIcons.smile, label: 'Positive'),
    _MoodOption(value: 5, icon: LucideIcons.laugh, label: 'Very Positive'),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          text: questionText,
          variant: AppTextVariant.labelText,
        ),
        const SizedBox(height: Spacing.sm),
        Row(
          children: [
            for (var index = 0; index < _moods.length; index++) ...[
              Expanded(
                child: Center(
                  child: _MoodButton(
                    option: _moods[index],
                    isSelected: selectedMood == _moods[index].value,
                    primaryColor: colorScheme.primary,
                    onTap: () => onChanged(_moods[index].value),
                  ),
                ),
              ),
              if (index < _moods.length - 1) const SizedBox(width: Spacing.sm),
            ],
          ],
        ),
      ],
    );
  }
}

class _MoodButton extends StatelessWidget {
  const _MoodButton({
    required this.option,
    required this.isSelected,
    required this.primaryColor,
    required this.onTap,
  });

  final _MoodOption option;
  final bool isSelected;
  final Color primaryColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foregroundColor = isSelected ? Colors.white : primaryColor;
    final backgroundColor = isSelected ? primaryColor : Colors.transparent;
    final borderColor = isSelected ? primaryColor : AppColors.borderColor;

    return Semantics(
      button: true,
      selected: isSelected,
      label: '${option.value} ${option.label}',
      child: Tooltip(
        message: '${option.value} ${option.label}',
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: MoodSelector._buttonSize,
            height: MoodSelector._buttonSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: backgroundColor,
              border: Border.all(color: borderColor),
            ),
            child: Icon(
              option.icon,
              size: MoodSelector._iconSize,
              color: foregroundColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _MoodOption {
  const _MoodOption({
    required this.value,
    required this.icon,
    required this.label,
  });

  final int value;
  final IconData icon;
  final String label;
}