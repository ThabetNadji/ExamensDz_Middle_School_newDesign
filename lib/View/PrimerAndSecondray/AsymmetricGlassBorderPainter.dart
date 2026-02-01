import 'dart:ui'; // ✅ Needed for ImageFilter
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// Reuse your existing AsymmetricGlassBorderPainter
class AsymmetricGlassBorderPainter extends CustomPainter {
  final double radius;
  AsymmetricGlassBorderPainter({this.radius = 20});

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withOpacity(0.4), // top-left
          Colors.white.withOpacity(0.0), // top-right
          Colors.white.withOpacity(0.4), // bottom-right
          Colors.white.withOpacity(0.0), // bottom-left
        ],
        stops: [0.0, 0.25, 0.75, 1.0],
      ).createShader(Offset.zero & size);

    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Your List.generate with Glass UI
List<Widget> buildGlassSubjectList(BuildContext context, List subjects,
    List<Animation<double>> _fadeAnimations,
    List<Animation<Offset>> _slideAnimations) {
  return List.generate(subjects.length, (index) {
    final subject = subjects[index];

    return FadeTransition(
      opacity: _fadeAnimations[index % 12],
      child: SlideTransition(
        position: _slideAnimations[index % 12],
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
          child: ClipRRect(
  borderRadius: BorderRadius.circular(20),
  child: Stack(
    children: [
      // Glass background
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              // Preserve original icon color
              Icon(
                subject['icon'],
                color: subject['color'],
                size: 28,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  subject['name'],
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 14,
                    fontFamily: 'DroidArabicKufi',
                    height: 1.5,
                    color: CupertinoColors.white,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // Asymmetric glass border
      Positioned.fill(
        child: IgnorePointer(
          child: CustomPaint(
            painter: AsymmetricGlassBorderPainter(radius: 20),
          ),
        ),
      ),
    ],
  ),
)

        ),
      ),
    );
  });
}
