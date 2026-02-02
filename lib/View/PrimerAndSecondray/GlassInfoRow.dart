import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GlassInfoRow extends StatelessWidget {
  const GlassInfoRow({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // 1️⃣ Glass blur background
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                //width: 600,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.52),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  textDirection: TextDirection.rtl,
                  children: const [
                    Icon(
                      CupertinoIcons.info_circle_fill,
                      color: CupertinoColors.activeBlue,
                      size: 28,
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        'فروض، إختبارات، ملخصات، دروس و تمارين مع الحل و الكثير من الملفات المفيدة في جميع المواد',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: 'DroidArabicKufi',
                          height: 1.5,
                          color: CupertinoColors.white,
                          decoration: TextDecoration.none, // 🚫 no underline
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 2️⃣ Asymmetric diagonal glass border
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: AsymmetricGlassBorderPainter(radius: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Painter for asymmetric diagonal glass border
class AsymmetricGlassBorderPainter extends CustomPainter {
  final double radius;
  AsymmetricGlassBorderPainter({this.radius = 28});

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
