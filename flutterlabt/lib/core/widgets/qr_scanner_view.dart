import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../theme/app_theme.dart';
import 'app_text.dart';
import 'primary_button.dart';

/// A reusable placeholder QR scanner view for MVP development.
///
/// This widget does not use the camera. Instead, it returns a fake QR string
/// when the simulate button is pressed.
class QRScannerView extends StatelessWidget {
  const QRScannerView({
    super.key,
    required this.onScanned,
    this.fakeQrValue = 'CLASS_101_SESSION_A',
  });

  static const double _scannerRadius = 16;
  static const double _iconSize = 48;
  static const String _placeholderImage =
      'https://via.placeholder.com/400x400?text=QR+Scanner';

  final ValueChanged<String> onScanned;
  final String fakeQrValue;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(_scannerRadius),
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(_placeholderImage),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
              Positioned.fill(
                child: CustomPaint(
                  painter: _DashedBorderPainter(
                    color: AppColors.borderColor,
                    radius: _scannerRadius,
                  ),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.92),
                  shape: BoxShape.circle,
                ),
                child: const Padding(
                  padding: EdgeInsets.all(Spacing.md),
                  child: Icon(
                    LucideIcons.qrCode,
                    size: _iconSize,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: Spacing.md),
        const AppText(
          text: 'Align the QR code within the frame',
          align: TextAlign.center,
        ),
        const SizedBox(height: Spacing.md),
        PrimaryButton(
          label: 'Simulate Scan',
          icon: LucideIcons.qrCode,
          onPressed: () => onScanned(fakeQrValue),
        ),
      ],
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({
    required this.color,
    required this.radius,
  });

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final rect = Offset.zero & size;
    final rRect = RRect.fromRectAndRadius(rect.deflate(1), Radius.circular(radius));
    final path = Path()..addRRect(rRect);

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = distance + 8;
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += 14;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}