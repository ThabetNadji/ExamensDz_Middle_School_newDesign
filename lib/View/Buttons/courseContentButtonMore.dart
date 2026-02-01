import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../PDFreader/Viewpdf.dart';

// ignore: must_be_immutable
class CourseContentButtonMore extends StatelessWidget {
  final Viewpdf viewpdf;
  final String titleBtn;

  const CourseContentButtonMore(this.viewpdf, this.titleBtn, {Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    String link = '';
    try {
      link = titleBtn.split("/").last;
      if (link.contains('.pdf')) {
        link = link.substring(0, link.indexOf('.pdf'));
      }
    } catch (e) {
      print(e);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => viewpdf),
          );
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              // Glass blur background
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height * 0.08,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Text(
                    link,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Kufi',
                      color: Colors.white,
                      fontSize: MediaQuery.of(context).size.height * 0.015,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              // Asymmetric diagonal glass border
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: AsymmetricGlassBorderPainter(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Painter for asymmetric diagonal glass border (top-left & bottom-right highlight)
class AsymmetricGlassBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final radius = 20.0;
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Diagonal gradient for asymmetric corners
    paint.shader = LinearGradient(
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
