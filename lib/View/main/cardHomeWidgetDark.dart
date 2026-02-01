import 'dart:ui';
import 'package:flutter/material.dart';
import 'branch.dart';

class cardHomeWidgetDark extends StatefulWidget {
  final String image, textDetail, textButton, year, level;

  const cardHomeWidgetDark(
      this.image, this.textDetail, this.textButton, this.year, this.level,
      {Key? key})
      : super(key: key);

  @override
  State<cardHomeWidgetDark> createState() => _cardHomeWidgetState();
}

class _cardHomeWidgetState extends State<cardHomeWidgetDark> {
  String get_year() => widget.year;
  String get_level() => widget.level;

  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      height: MediaQuery.of(context).size.height * 0.23,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            // 🌫 Glass blur background
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(isDark ? 0.10 : 0.65),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.18),
                      blurRadius: 30,
                      offset: const Offset(0, 18),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
            ),

            // 🖼 Background illustration
            Positioned(
              left: -30,
              bottom: -30,
              child: Opacity(
                opacity: 0.18,
                child: Image.asset(
                  widget.image,
                  height: 150,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // Asymmetric glass border
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: AsymmetricGlassBorderPainter(),
                ),
              ),
            ),

            // 📄 Content
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // 📝 Text
                  Text(
                    widget.textDetail,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      fontFamily: 'DroidArabicKufi',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      height: 1.45,
                      color: isDark
                          ? Colors.white.withOpacity(0.95)
                          : Colors.black87,
                    ),
                  ),
                  const Spacer(),

                  // 🔘 Glass button
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: GestureDetector(
                      onTapDown: (_) => setState(() => _pressed = true),
                      onTapUp: (_) => setState(() => _pressed = false),
                      onTapCancel: () => setState(() => _pressed = false),
                      onTap: () {
                        final br = branch(get_year(), get_level());
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => br),
                        );
                      },
                      child: AnimatedScale(
                        scale: _pressed ? 0.96 : 1.0,
                        duration: const Duration(milliseconds: 120),
                        curve: Curves.easeOut,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: BackdropFilter(
                            filter:
                                ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18, vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.arrow_back_ios_new,
                                    size: 16,
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    widget.textButton.toUpperCase(),
                                    style: TextStyle(
                                      fontFamily: 'DroidArabicKufi',
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.6,
                                      color: Colors.white.withOpacity(0.95),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Painter for asymmetric diagonal glass border (top-left & bottom-right highlight)
class AsymmetricGlassBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final radius = 28.0;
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
