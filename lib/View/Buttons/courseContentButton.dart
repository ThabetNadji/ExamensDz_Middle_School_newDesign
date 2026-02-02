import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../PDFreader/Viewpdf.dart';

// ignore: must_be_immutable
class CourseContentButton extends StatelessWidget {
  final Viewpdf viewpdf;
  final String titleBtn, yearX;
  final String fullPath;

  const CourseContentButton(
    this.viewpdf,
    this.titleBtn,
    this.yearX,
    this.fullPath, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String link = '', annee = '';
    bool withCorrection = false;

    if (fullPath.isNotEmpty) {
      String f = fullPath.split("/").last;
      if (f.startsWith('C')) withCorrection = true;
      if (f.length >= 6) {
        annee = f.substring(2, 6);
      }
    }

    try {
      if (yearX.isNotEmpty) {
        link = titleBtn.split("/").last;
        if (link.contains('.pdf')) {
          link = link.substring(0, link.indexOf('.pdf'));
        }
      }
    } catch (_) {}

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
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
              // Glass background
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      vertical: 18, horizontal: 20),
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
                  child: _buildContent(context, annee, withCorrection, link),
                ),
              ),
              // Asymmetric glass border highlight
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

  Widget _buildContent(
      BuildContext context, String annee, bool withCorrection, String link) {
    TextStyle baseStyle = const TextStyle(
      fontFamily: 'DroidArabicKufi',
      fontSize: 16,
      color: Colors.white,
      fontWeight: FontWeight.w600,
    );

    // Clean up titleBtn (remove .pdf extension if present)
    String cleanedTitle = titleBtn;
    if (cleanedTitle.toLowerCase().contains('.pdf')) {
      cleanedTitle = cleanedTitle.substring(0, cleanedTitle.toLowerCase().indexOf('.pdf'));
    }

    // Determine if we should show "Model X" or just the cleaned title
    // (BEM subjects now pass the actual filename, others pass a numeric index)
    bool isNumeric = int.tryParse(cleanedTitle) != null;
    String displayTitle = isNumeric ? 'النموذج رقم $cleanedTitle' : cleanedTitle;

    if (yearX.isEmpty && fullPath.isEmpty) {
      return Text(
        displayTitle,
        textAlign: TextAlign.center,
        style: baseStyle,
      );
    }

    if (yearX.isEmpty && fullPath.isNotEmpty) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(displayTitle, style: baseStyle),
          const SizedBox(height: 6),
          Text('السنة الدراسية $annee',
              style: baseStyle.copyWith(
                color: Colors.white70,
                fontWeight: FontWeight.w400,
              )),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('التصحيح', style: baseStyle.copyWith(fontSize: 15)),
              const SizedBox(width: 6),
              Icon(
                withCorrection
                    ? CupertinoIcons.check_mark_circled_solid
                    : CupertinoIcons.xmark_circle_fill,
                size: 18,
                color: withCorrection
                    ? Colors.greenAccent
                    : Colors.redAccent,
              ),
            ],
          ),
        ],
      );
    }

    return Text(
      displayTitle,
      textAlign: TextAlign.center,
      style: baseStyle,
    );
  }
}

/// Painter for asymmetric diagonal glass border
class AsymmetricGlassBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final radius = 20.0;
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );

    // Paint the border along the edges
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Linear gradient from top-left (bright) → bottom-right (bright)
    // top-right & bottom-left will be transparent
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
