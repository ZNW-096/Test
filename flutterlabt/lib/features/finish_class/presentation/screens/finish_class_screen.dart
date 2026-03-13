import 'package:flutter/material.dart';

import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/scan_section.dart';
import '../../../../services/database_service.dart';
import '../../../../theme/app_theme.dart';

class FinishClassScreen extends StatefulWidget {
  const FinishClassScreen({
    super.key,
    required this.className,
  });

  final String className;

  @override
  State<FinishClassScreen> createState() => _FinishClassScreenState();
}

class _FinishClassScreenState extends State<FinishClassScreen> {
  static const double _mockLatitude = 14.072;
  static const double _mockLongitude = 100.607;

  final TextEditingController _learnedTopicController = TextEditingController();
  final TextEditingController _feedbackController = TextEditingController();

  DateTime? _timestamp;
  double? _latitude;
  double? _longitude;
  String? _scannedQr;

  @override
  void dispose() {
    _learnedTopicController.dispose();
    _feedbackController.dispose();
    super.dispose();
  }

  void _handleFinishClass() {
    setState(() {
      _timestamp = DateTime.now();
      _latitude = _mockLatitude;
      _longitude = _mockLongitude;
    });
  }

  Future<void> _handleSubmitReflection() async {
    final timestamp = _timestamp ?? DateTime.now();
    final latitude = _latitude ?? _mockLatitude;
    final longitude = _longitude ?? _mockLongitude;

    await DatabaseService.instance.insertClassCompletion(
      className: widget.className,
      timestamp: timestamp.toIso8601String(),
      latitude: latitude,
      longitude: longitude,
      learnedToday: _learnedTopicController.text,
      feedback: _feedbackController.text,
    );

    debugPrint('scannedQr: ${_scannedQr ?? 'not scanned'}');

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Class completion recorded'),
        duration: Duration(seconds: 2),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    const sectionGap = Spacing.md + Spacing.xs;

    return Scaffold(
      appBar: AppBar(title: const Text('Finish Class')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(Spacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppText(
                text: 'Finish Class: ${widget.className}',
                variant: AppTextVariant.headingLarge,
              ),
              const SizedBox(height: sectionGap),
              PrimaryButton(
                label: 'Finish Class',
                onPressed: _handleFinishClass,
              ),
              if (_timestamp != null) ...[
                const SizedBox(height: Spacing.sm),
                const AppText(
                  text: 'Session completion started',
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
                label: 'What did you learn today?',
                controller: _learnedTopicController,
                maxLines: 3,
              ),
              const SizedBox(height: sectionGap),
              AppTextField(
                label: 'Feedback about the class or instructor',
                controller: _feedbackController,
                maxLines: 3,
              ),
              const SizedBox(height: sectionGap),
              PrimaryButton(
                label: 'Submit Reflection',
                onPressed: _handleSubmitReflection,
              ),
            ],
          ),
        ),
      ),
    );
  }
}