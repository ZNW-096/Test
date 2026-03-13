import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import 'app_text.dart';
import 'qr_scanner_view.dart';

/// A reusable QR scan section for check-in and finish-class flows.
class ScanSection extends StatelessWidget {
  const ScanSection({
    super.key,
    required this.onScan,
  });

  final ValueChanged<String> onScan;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AppText(
            text: 'Scan Class QR Code',
            variant: AppTextVariant.headingMedium,
          ),
          const SizedBox(height: Spacing.md),
          QRScannerView(
            fakeQrValue: 'CLASS_101_WEEK3',
            onScanned: onScan,
          ),
          const SizedBox(height: Spacing.md),
          const AppText(
            text: 'Scan the QR code provided by your instructor to confirm your attendance.',
            variant: AppTextVariant.bodySmall,
          ),
        ],
      ),
    );
  }
}