import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';

// Flat vector illustrations for onboarding slides that don't have a
// pre-rendered asset, drawn directly with CustomPainter so there's no
// dependency on an external image file.

class InstrumentsIllustration extends StatelessWidget {
  final Size size;
  const InstrumentsIllustration({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: size, painter: _InstrumentsPainter());
  }
}

class _InstrumentsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primaryLight, Colors.white],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    final cx = size.width / 2;
    final cy = size.height * 0.33;

    canvas.drawCircle(
      Offset(cx, cy),
      size.width * 0.32,
      Paint()..color = AppColors.secondary1.withValues(alpha: 0.15),
    );

    final bagWidth = size.width * 0.34;
    final bagHeight = size.width * 0.34;
    final bagRect = Rect.fromCenter(
      center: Offset(cx, cy + bagHeight * 0.1),
      width: bagWidth,
      height: bagHeight,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(bagRect, const Radius.circular(18)),
      Paint()..color = AppColors.primary,
    );

    final handlePath = Path()
      ..moveTo(cx - bagWidth * 0.22, bagRect.top)
      ..quadraticBezierTo(
        cx,
        bagRect.top - bagHeight * 0.3,
        cx + bagWidth * 0.22,
        bagRect.top,
      );
    canvas.drawPath(
      handlePath,
      Paint()
        ..color = AppColors.secondary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );

    final toolPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;
    final mirrorHead = Offset(
      bagRect.right - bagWidth * 0.1,
      bagRect.top + bagHeight * 0.15,
    );
    canvas.drawLine(
      Offset(bagRect.left + bagWidth * 0.2, bagRect.top + bagHeight * 0.75),
      mirrorHead,
      toolPaint,
    );
    canvas.drawCircle(mirrorHead, bagWidth * 0.1, Paint()..color = Colors.white);
    canvas.drawCircle(
      mirrorHead,
      bagWidth * 0.1,
      Paint()
        ..color = AppColors.primary.withValues(alpha: 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    final tagCenter = Offset(cx + bagWidth * 0.55, cy - bagHeight * 0.45);
    final tagPath = Path()
      ..moveTo(tagCenter.dx - 26, tagCenter.dy - 16)
      ..lineTo(tagCenter.dx + 10, tagCenter.dy - 16)
      ..lineTo(tagCenter.dx + 26, tagCenter.dy)
      ..lineTo(tagCenter.dx + 10, tagCenter.dy + 16)
      ..lineTo(tagCenter.dx - 26, tagCenter.dy + 16)
      ..close();
    canvas.drawPath(tagPath, Paint()..color = AppColors.secondaryLight);
    canvas.drawCircle(
      Offset(tagCenter.dx - 14, tagCenter.dy),
      3.5,
      Paint()..color = Colors.white,
    );

    canvas.drawCircle(
      Offset(cx - size.width * 0.3, cy + size.height * 0.08),
      8,
      Paint()..color = AppColors.secondary1.withValues(alpha: 0.5),
    );
    canvas.drawCircle(
      Offset(cx + size.width * 0.32, cy + size.height * 0.2),
      6,
      Paint()..color = AppColors.primary.withValues(alpha: 0.4),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class WebinarIllustration extends StatelessWidget {
  final Size size;
  const WebinarIllustration({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: size, painter: _WebinarPainter());
  }
}

class _WebinarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.secondary.withValues(alpha: 0.12), Colors.white],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    final cx = size.width / 2;
    final cy = size.height * 0.32;

    canvas.drawCircle(
      Offset(cx, cy),
      size.width * 0.34,
      Paint()..color = AppColors.primary.withValues(alpha: 0.12),
    );

    final screenWidth = size.width * 0.5;
    final screenHeight = screenWidth * 0.68;
    final screenRect = Rect.fromCenter(
      center: Offset(cx, cy - screenHeight * 0.08),
      width: screenWidth,
      height: screenHeight,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(screenRect, const Radius.circular(14)),
      Paint()..color = AppColors.secondary,
    );
    final innerRect = screenRect.deflate(screenWidth * 0.045);
    canvas.drawRRect(
      RRect.fromRectAndRadius(innerRect, const Radius.circular(8)),
      Paint()..color = Colors.white,
    );

    final playCenter = innerRect.center;
    canvas.drawCircle(
      playCenter,
      screenWidth * 0.14,
      Paint()..color = AppColors.primary.withValues(alpha: 0.15),
    );
    final triangle = Path()
      ..moveTo(playCenter.dx - 10, playCenter.dy - 14)
      ..lineTo(playCenter.dx - 10, playCenter.dy + 14)
      ..lineTo(playCenter.dx + 14, playCenter.dy)
      ..close();
    canvas.drawPath(triangle, Paint()..color = AppColors.primary);

    final standTop = screenRect.bottom;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx, standTop + 14),
          width: screenWidth * 0.14,
          height: 22,
        ),
        const Radius.circular(4),
      ),
      Paint()..color = AppColors.secondary,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx, standTop + 28),
          width: screenWidth * 0.46,
          height: 10,
        ),
        const Radius.circular(5),
      ),
      Paint()..color = AppColors.secondary,
    );

    final avatarY = cy + screenHeight * 0.95;
    final avatarColors = [
      AppColors.secondaryLight,
      AppColors.secondary1,
      AppColors.primary,
    ];
    for (var i = 0; i < 3; i++) {
      final dx = cx + (i - 1) * screenWidth * 0.32;
      canvas.drawCircle(
        Offset(dx, avatarY),
        screenWidth * 0.1,
        Paint()..color = avatarColors[i].withValues(alpha: 0.85),
      );
      canvas.drawCircle(
        Offset(dx, avatarY - screenWidth * 0.04),
        screenWidth * 0.045,
        Paint()..color = Colors.white.withValues(alpha: 0.9),
      );
    }

    final signalOrigin = Offset(screenRect.right - 4, screenRect.top + 6);
    for (var i = 1; i <= 3; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: signalOrigin, radius: 10.0 * i),
        -0.9,
        1.0,
        false,
        Paint()
          ..color = AppColors.secondaryLight.withValues(alpha: 1 - i * 0.2)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class JobsIllustration extends StatelessWidget {
  final Size size;
  const JobsIllustration({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: size, painter: _JobsPainter());
  }
}

class _JobsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.secondary1.withValues(alpha: 0.14), Colors.white],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    final cx = size.width / 2;
    final cy = size.height * 0.33;

    canvas.drawCircle(
      Offset(cx, cy),
      size.width * 0.34,
      Paint()..color = AppColors.secondary1.withValues(alpha: 0.14),
    );

    final caseWidth = size.width * 0.42;
    final caseHeight = caseWidth * 0.72;
    final caseRect = Rect.fromCenter(
      center: Offset(cx, cy + caseHeight * 0.15),
      width: caseWidth,
      height: caseHeight,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(caseRect, const Radius.circular(16)),
      Paint()..color = AppColors.secondary,
    );

    final handleRect = Rect.fromCenter(
      center: Offset(cx, caseRect.top - caseHeight * 0.14),
      width: caseWidth * 0.3,
      height: caseHeight * 0.26,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(handleRect, const Radius.circular(8)),
      Paint()
        ..color = AppColors.secondary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7,
    );

    canvas.drawRect(
      Rect.fromCenter(
        center: caseRect.center,
        width: caseWidth,
        height: caseHeight * 0.14,
      ),
      Paint()..color = AppColors.primary,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: caseRect.center, width: 20, height: 14),
        const Radius.circular(3),
      ),
      Paint()..color = AppColors.secondaryLight,
    );

    final cardCenter = Offset(cx + caseWidth * 0.62, cy - caseHeight * 0.35);
    final cardRect = Rect.fromCenter(
      center: cardCenter,
      width: caseWidth * 0.52,
      height: caseHeight * 0.62,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(cardRect, const Radius.circular(10)),
      Paint()..color = Colors.white,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(cardRect, const Radius.circular(10)),
      Paint()
        ..color = AppColors.primary.withValues(alpha: 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    final lineColors = [
      AppColors.secondary1,
      AppColors.primary,
      AppColors.secondaryLight,
    ];
    for (var i = 0; i < 3; i++) {
      final y = cardRect.top + cardRect.height * (0.22 + i * 0.28);
      canvas.drawCircle(
        Offset(cardRect.left + 14, y),
        5,
        Paint()..color = lineColors[i],
      );
      canvas.drawLine(
        Offset(cardRect.left + 24, y),
        Offset(cardRect.right - 14, y),
        Paint()
          ..color = AppColors.primary.withValues(alpha: 0.2)
          ..strokeWidth = 4
          ..strokeCap = StrokeCap.round,
      );
    }

    final badgeCenter = Offset(
      caseRect.left + caseWidth * 0.1,
      caseRect.bottom + 6,
    );
    canvas.drawCircle(badgeCenter, 16, Paint()..color = AppColors.secondaryLight);
    final plusPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      badgeCenter - const Offset(7, 0),
      badgeCenter + const Offset(7, 0),
      plusPaint,
    );
    canvas.drawLine(
      badgeCenter - const Offset(0, 7),
      badgeCenter + const Offset(0, 7),
      plusPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
