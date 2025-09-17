// lib/main.dart
// Team members: [Your Name] (Solo)
// Course: In-Class Activity 04 - Drawing with Flutter
// NOTE: If you have a partner, add their name above as required by the assignment.

import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const EmojiDrawingApp());
}

class EmojiDrawingApp extends StatelessWidget {
  const EmojiDrawingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Emoji Drawing App',
      theme: ThemeData(useMaterial3: true, primarySwatch: Colors.blue),
      home: const EmojiHomePage(),
    );
  }
}

class EmojiHomePage extends StatefulWidget {
  const EmojiHomePage({super.key});

  @override
  State<EmojiHomePage> createState() => _EmojiHomePageState();
}

class _EmojiHomePageState extends State<EmojiHomePage> {
  String _selectedEmoji = 'Smiley';
  bool _gradientBackground = true;
  double _canvasSize = 360;

  CustomPainter _getPainter() {
    switch (_selectedEmoji) {
      case 'Party':
        return PartyFacePainter();
      case 'Heart':
        return HeartPainter();
      case 'Smiley':
      default:
        return SmileyPainter();
    }
  }

  @override
  Widget build(BuildContext context) {
    final painter = _getPainter();

    return Scaffold(
      appBar: AppBar(title: const Text('Emoji Drawing - In-Class Activity 4')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 8,
                children: [
                  const Text('Choose emoji:'),
                  DropdownButton<String>(
                    value: _selectedEmoji,
                    items: <String>['Smiley', 'Party', 'Heart']
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (v) => setState(() {
                      _selectedEmoji = v!;
                    }),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Gradient background'),
                      Switch(
                        value: _gradientBackground,
                        onChanged: (v) => setState(() => _gradientBackground = v),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _canvasSize = (_canvasSize == 360) ? 280 : 360;
                      });
                    },
                    child: const Text('Toggle Canvas Size'),
                  )
                ],
              ),
              const SizedBox(height: 14),
              Container(
                width: _canvasSize,
                height: _canvasSize,
                decoration: _gradientBackground
                    ? BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.blue.shade200,
                      Colors.white,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(blurRadius: 6, offset: Offset(2, 3), color: Colors.black26)
                  ],
                )
                    : BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: CustomPaint(
                  painter: painter,
                  size: Size(_canvasSize, _canvasSize),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Tip: Add your partner name(s) at the top of this file before submitting. '
                    'You can export the APK with `flutter build apk --release`.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Smiley face painter
class SmileyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) * 0.40;

    // Face (radial gradient)
    final faceRect = Rect.fromCircle(center: center, radius: radius);
    final facePaint = Paint()
      ..shader = RadialGradient(
        colors: [Colors.yellow.shade700, Colors.yellow.shade200],
      ).createShader(faceRect);

    canvas.drawCircle(center, radius, facePaint);

    // Eyes
    final eyePaint = Paint()..color = Colors.black;
    final eyeRadius = radius * 0.12;
    final leftEye = center + Offset(-radius * 0.35, -radius * 0.20);
    final rightEye = center + Offset(radius * 0.35, -radius * 0.20);
    canvas.drawCircle(leftEye, eyeRadius, eyePaint);
    canvas.drawCircle(rightEye, eyeRadius, eyePaint);

    // Smile (arc)
    final mouthPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.12
      ..strokeCap = StrokeCap.round;
    final mouthRect = Rect.fromCenter(center: center + Offset(0, radius * 0.18), width: radius * 1.4, height: radius * 1.0);
    canvas.drawArc(mouthRect, pi * 0.15, pi * 0.7, false, mouthPaint);

    // Optional blush - small semi-transparent circles
    final blushPaint = Paint()..color = Colors.pink.withOpacity(0.22);
    canvas.drawCircle(center + Offset(-radius * 0.55, radius * 0.05), radius * 0.15, blushPaint);
    canvas.drawCircle(center + Offset(radius * 0.55, radius * 0.05), radius * 0.15, blushPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// Party face: smiley + hat + confetti
class PartyFacePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) * 0.40;

    // Face with gradient
    final faceRect = Rect.fromCircle(center: center, radius: radius);
    final facePaint = Paint()
      ..shader = RadialGradient(
        colors: [Colors.orange.shade300, Colors.yellow.shade200],
      ).createShader(faceRect);
    canvas.drawCircle(center, radius, facePaint);

    // Eyes
    final eyePaint = Paint()..color = Colors.brown.shade900;
    final eyeRadius = radius * 0.11;
    canvas.drawCircle(center + Offset(-radius * 0.32, -radius * 0.22), eyeRadius, eyePaint);
    canvas.drawCircle(center + Offset(radius * 0.32, -radius * 0.22), eyeRadius, eyePaint);

    // Big smile
    final mouthPaint = Paint()
      ..color = Colors.brown.shade900
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.12
      ..strokeCap = StrokeCap.round;
    final mouthRect = Rect.fromCenter(center: center + Offset(0, radius * 0.22), width: radius * 1.35, height: radius * 1.05);
    canvas.drawArc(mouthRect, pi * 0.12, pi * 0.76, false, mouthPaint);

    // Party hat (triangle)
    final hatTop = center + Offset(0, -radius * 1.05);
    final hatLeft = center + Offset(-radius * 0.45, -radius * 0.35);
    final hatRight = center + Offset(radius * 0.45, -radius * 0.35);
    final hatPath = Path()
      ..moveTo(hatTop.dx, hatTop.dy)
      ..lineTo(hatLeft.dx, hatLeft.dy)
      ..lineTo(hatRight.dx, hatRight.dy)
      ..close();
    final hatPaint = Paint()
      ..shader = LinearGradient(colors: [Colors.purple, Colors.pink]).createShader(Rect.fromPoints(hatTop, hatRight));
    canvas.drawPath(hatPath, hatPaint);

    // Hat trim
    final trimPaint = Paint()..color = Colors.white..style = PaintingStyle.fill;
    canvas.drawOval(Rect.fromCenter(center: center + Offset(0, -radius * 0.26), width: radius * 0.8, height: radius * 0.18), trimPaint);

    // Confetti - drawn programmatically
    final confettiColors = [Colors.red, Colors.green, Colors.blue, Colors.orange, Colors.purple];
    final confettiPaint = Paint();
    final confettiPositions = [
      Offset(-radius * 0.9, -radius * 0.9),
      Offset(-radius * 0.6, -radius * 0.8),
      Offset(radius * 0.0, -radius * 1.05),
      Offset(radius * 0.6, -radius * 0.9),
      Offset(radius * 0.9, -radius * 0.75),
      Offset(-radius * 0.7, -radius * 0.3),
      Offset(radius * 0.75, -radius * 0.1),
      Offset(-radius * 0.2, radius * 0.9),
      Offset(radius * 0.4, radius * 0.8),
    ];
    for (int i = 0; i < confettiPositions.length; i++) {
      confettiPaint.color = confettiColors[i % confettiColors.length];
      final pos = center + confettiPositions[i];
      // draw small rotated rectangles or circles
      if (i % 2 == 0) {
        canvas.drawRect(Rect.fromCenter(center: pos, width: radius * 0.08, height: radius * 0.04), confettiPaint);
      } else {
        canvas.drawCircle(pos, radius * 0.05, confettiPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// Heart painter
class HeartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final scale = min(size.width, size.height) / 3.8;

    final path = Path();
    // build heart path using cubic beziers
    path.moveTo(cx, cy + scale * 0.6);
    path.cubicTo(cx + scale * 1.6, cy - scale * 0.4, cx + scale * 0.9, cy - scale * 1.6, cx, cy - scale * 0.5);
    path.cubicTo(cx - scale * 0.9, cy - scale * 1.6, cx - scale * 1.6, cy - scale * 0.4, cx, cy + scale * 0.6);
    path.close();

    final bounds = path.getBounds();
    final paint = Paint()
      ..shader = LinearGradient(colors: [Colors.red.shade700, Colors.pink.shade300])
          .createShader(Rect.fromLTWH(bounds.left, bounds.top, bounds.width, bounds.height))
      ..style = PaintingStyle.fill;

    canvas.drawPath(path, paint);

    // Add a subtle highlight
    final highlight = Paint()
      ..color = Colors.white.withOpacity(0.18)
      ..style = PaintingStyle.fill;
    canvas.drawOval(Rect.fromCenter(center: Offset(cx - scale * 0.18, cy - scale * 0.3), width: scale * 0.7, height: scale * 0.35), highlight);

    // Optionally draw an outline
    final outline = Paint()
      ..color = Colors.red.shade900
      ..style = PaintingStyle.stroke
      ..strokeWidth = scale * 0.06;
    canvas.drawPath(path, outline);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
