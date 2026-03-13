import 'package:flutter/material.dart';

import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/mood_selector.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/scan_section.dart';
import '../../../../services/database_service.dart';
import '../../../../theme/app_theme.dart';

class CheckInScreen extends StatefulWidget {
  const CheckInScreen({
    super.key,
    required this.className,
  });

  final String className;

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  static const double _mockLatitude = 14.072;
  static const double _mockLongitude = 100.607;

  final TextEditingController _previousTopicController = TextEditingController();
  final TextEditingController _expectedTopicController = TextEditingController();

  DateTime? _timestamp;
  double? _latitude;
  double? _longitude;
  int? _selectedMood;
  String? _scannedQr;

  @override
  void dispose() {
    _previousTopicController.dispose();
    _expectedTopicController.dispose();
    super.dispose();
  }

  void _handleStartCheckIn() {
    setState(() {
      _timestamp = DateTime.now();
      _latitude = _mockLatitude;
      _longitude = _mockLongitude;
    });
  }

  Future<void> _handleSubmit() async {
    final timestamp = _timestamp ?? DateTime.now();
    final latitude = _latitude ?? _mockLatitude;
    final longitude = _longitude ?? _mockLongitude;

    await DatabaseService.instance.insertCheckIn(
      className: widget.className,
      timestamp: timestamp.toIso8601String(),
      latitude: latitude,
      longitude: longitude,
      previousTopic: _previousTopicController.text,
      expectedTopic: _expectedTopicController.text,
      mood: _selectedMood ?? 3,
    );

    debugPrint('scannedQr: ${_scannedQr ?? 'not scanned'}');

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Check-in recorded successfully'),
        duration: Duration(seconds: 2),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    const sectionGap = Spacing.md + Spacing.xs;

    return Scaffold(
      appBar: AppBar(title: const Text('Check-in')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(Spacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppText(
                text: 'Check-in for ${widget.className}',
                variant: AppTextVariant.headingLarge,
              ),
              const SizedBox(height: sectionGap),
              PrimaryButton(
                label: 'Start Check-in',
                onPressed: _handleStartCheckIn,
              ),
              if (_timestamp != null) ...[
                const SizedBox(height: Spacing.sm),
                const AppText(
                  text: 'Location and time recorded',
                  variant: AppTextVariant.bodySmall,
                ),
              ],
              const SizedBox(height: sectionGap),
              ScanSection(
                onScan: (qrValue) {
                  setState(() {
                    _scannedQr = qrValue;
                  });
                },
              ),
              const SizedBox(height: sectionGap),
              AppTextField(
                label: 'What topic was covered in the previous class?',
                hint: 'Example: Introduction to Flutter Widgets',
                controller: _previousTopicController,
                maxLines: 2,
              ),
              const SizedBox(height: sectionGap),
              AppTextField(
                label: 'What topic do you expect to learn today?',
                hint: 'Example: State Management',
                controller: _expectedTopicController,
                maxLines: 2,
              ),
              const SizedBox(height: sectionGap),
              MoodSelector(
                questionText: 'How are you feeling before class?',
                selectedMood: _selectedMood,
                onChanged: (mood) {
                  setState(() {
                    _selectedMood = mood;
                  });
                },
              ),
              const SizedBox(height: sectionGap),
              PrimaryButton(
                label: 'Submit Check-in',
                onPressed: _handleSubmit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}