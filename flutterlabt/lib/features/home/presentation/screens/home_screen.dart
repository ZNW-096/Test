import 'package:flutter/material.dart';

import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/class_list_item.dart';
import '../../../check_in/presentation/screens/check_in_screen.dart';
import '../../../finish_class/presentation/screens/finish_class_screen.dart';
import '../../../../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<_ClassInfo> _classes = [
    _ClassInfo(
      className: 'Software Architecture',
      instructor: 'Dr. Ananda',
    ),
    _ClassInfo(
      className: 'Mobile App Development',
      instructor: 'Prof. Somchai',
    ),
    _ClassInfo(
      className: 'Database Systems',
      instructor: 'Dr. Nida',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    const pageGap = Spacing.md + Spacing.xs;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Class Check-in'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(Spacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppText(
              text: 'Select Your Class',
              variant: AppTextVariant.headingLarge,
            ),
            const SizedBox(height: Spacing.sm),
            const AppText(
              text: 'Choose Check-in when class starts or Check-out when class ends.',
              variant: AppTextVariant.bodySmall,
            ),
            const SizedBox(height: pageGap),
            Expanded(
              child: ListView.separated(
                itemCount: _classes.length,
                separatorBuilder: (context, index) => const SizedBox(height: Spacing.md),
                itemBuilder: (context, index) {
                  final classInfo = _classes[index];
                  return ClassListItem(
                    className: classInfo.className,
                    instructor: classInfo.instructor,
                    onCheckIn: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => CheckInScreen(
                            className: classInfo.className,
                          ),
                        ),
                      );
                    },
                    onCheckOut: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => FinishClassScreen(
                            className: classInfo.className,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ClassInfo {
  const _ClassInfo({
    required this.className,
    required this.instructor,
  });

  final String className;
  final String instructor;
}