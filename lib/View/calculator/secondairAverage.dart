import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
import 'package:myEduApp/Services/averageCalculator.dart';
import '../ad_helper/interstitialAds.dart';
import '../ad_helper/nativeAds.dart';
import '../main/app_colors.dart';

class secondairAverage extends StatefulWidget {
  const secondairAverage({Key? key}) : super(key: key);

  @override
  State<secondairAverage> createState() => _secondairAverageState();
}

class _secondairAverageState extends State<secondairAverage> with TickerProviderStateMixin {
  final interstitlaAds _interstitialAds = interstitlaAds();
  final _averageCalculator = averageCalculator();
  final firstTrim = TextEditingController();
  final secondTrim = TextEditingController();
  final thirdTrim = TextEditingController();
  
  final _focusNode1 = FocusNode();
  final _focusNode2 = FocusNode();
  final _focusNode3 = FocusNode();
  
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _animationController.forward();

    _focusNode1.addListener(() => setState(() {}));
    _focusNode2.addListener(() => setState(() {}));
    _focusNode3.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _animationController.dispose();
    firstTrim.dispose();
    secondTrim.dispose();
    thirdTrim.dispose();
    _focusNode1.dispose();
    _focusNode2.dispose();
    _focusNode3.dispose();
    super.dispose();
  }

  void _onBack() {
    try {
      _interstitialAds.interstitialAd?.show();
    } catch (_) {}
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: CupertinoPageScaffold(
      backgroundColor: AppColors.mainBackground, // Ultra dark
      navigationBar: CupertinoNavigationBar(
        middle: Text(
          'معدل القبول للثانوي',
          style: TextStyle(
            fontFamily: 'DroidArabicKufi',
            fontWeight: FontWeight.w600,
            color: isDark ? CupertinoColors.white : CupertinoColors.black,
            decoration: TextDecoration.none,
          ),
        ),
        leading: CupertinoNavigationBarBackButton(
          color: isDark ? CupertinoColors.white : CupertinoColors.black,
          onPressed: _onBack,
        ),
        backgroundColor: isDark ? AppColors.navBarBackground : const Color(0xFFF2F2F7).withOpacity(0.8),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 16),
                
                // Info Card
                _buildInfoCard(isDark),
                
                const SizedBox(height: 16),
                const nativeAds(),
                const SizedBox(height: 24),
                
                // Trimester Inputs
                _buildAnimatedInputCard(0, 'الفصل الأول', CupertinoIcons.number_circle_fill, firstTrim, _focusNode1, isDark),
                _buildAnimatedInputCard(1, 'الفصل الثاني', CupertinoIcons.number_circle_fill, secondTrim, _focusNode2, isDark),
                _buildAnimatedInputCard(2, 'الفصل الثالث', CupertinoIcons.number_circle_fill, thirdTrim, _focusNode3, isDark),

                const SizedBox(height: 32),
                
                // Calculate Button
                _buildCalculateButton(),
                
                const SizedBox(height: 48),
              ],
            ),
          ),
        ),
      ),
    ));
  }

  Widget _buildInfoCard(bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF167F57),
            const Color(0xFF167F99).withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: const Column(
        children: [
          Text(
            'معدل الإنقاذ',
            textAlign: TextAlign.center,
            style: const TextStyle(
  fontFamily: 'DroidArabicKufi',
  fontSize: 20,
  color: Colors.white,
  height: 1.4, // ⭐ FIX
  decoration: TextDecoration.none,
),

          ),
          
          SizedBox(height: 8),
          Text(
            'هو المعدل الأدنى الذي يجب أن تتحصل عليه في شهادة التعليم المتوسط لضمان الإنتقال إلى السنة أولى ثانوي',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'DroidArabicKufi',
              fontSize: 12,
              color: Colors.white,
              decoration: TextDecoration.none,
            ),
          ),
          SizedBox(height: 4),
          Text(
            '(كلما كان هذا المعدل أقل من 10 فهذا جيد لك)',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'DroidArabicKufi',
              color: Colors.orangeAccent,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedInputCard(int index, String label, IconData icon, TextEditingController controller, FocusNode focusNode, bool isDark) {
    bool isFocused = focusNode.hasFocus;
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        final double start = index * 0.1;
        final double end = (start + 0.4).clamp(0.0, 1.0);
        final Animation<double> animation = CurvedAnimation(
          parent: _animationController,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        );

        return Opacity(
          opacity: animation.value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - animation.value)),
            child: child,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              // Glass blur background
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: isFocused 
                        ? Colors.white.withOpacity(0.15) 
                        : Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isFocused ? Colors.green.withOpacity(0.5) : Colors.white.withOpacity(0.1),
                      width: isFocused ? 2 : 1,
                    ),
                    boxShadow: isFocused ? [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.2),
                        blurRadius: 15,
                        spreadRadius: 1,
                      )
                    ] : [],
                  ),
                  child: Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(icon, color: Colors.green, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          label,
                          textDirection: TextDirection.rtl,
                          style: const TextStyle(
                            fontFamily: 'DroidArabicKufi',
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: CupertinoColors.white,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 100,
                        child: CupertinoTextField(
                          controller: controller,
                          placeholder: '00.00',
                          placeholderStyle: TextStyle(
                            color: CupertinoColors.white.withOpacity(0.3), 
                            fontSize: 13,
                            fontFamily: 'monospace',
                          ),
                          textAlign: TextAlign.center,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          inputFormatters: [CustomRangeTextInputFormatter()],
                          decoration: BoxDecoration(
                            color: isFocused 
                                ? Colors.black.withOpacity(0.4) 
                                : Colors.black.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isFocused ? Colors.green.withOpacity(0.5) : Colors.white.withOpacity(0.1),
                              width: 1,
                            ),
                          ),
                          focusNode: focusNode,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: CupertinoColors.white,
                            decoration: TextDecoration.none,
                            fontFamily: 'monospace',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Asymmetric diagonal glass border highlight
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

  Widget _buildCalculateButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        color: Colors.green,
        borderRadius: BorderRadius.circular(16),
        child: const Text(
          'احسب معدل القبول',
          style: TextStyle(
            fontFamily: 'DroidArabicKufi',
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 18,
          ),
        ),
        onPressed: _calculate,
      ),
    );
  }

  void _calculate() {
    double trim1 = double.tryParse(firstTrim.text) ?? 0.0;
    double trim2 = double.tryParse(secondTrim.text) ?? 0.0;
    double trim3 = double.tryParse(thirdTrim.text) ?? 0.0;

    if (trim1 == 0 || trim2 == 0 || trim3 == 0) {
      _showModernResultDialog(
        isSuccess: false,
        title: 'تنبيـــه',
        message: 'يرجى إدخال معدلات الفصول الثلاثة بشكل صحيح',
        isError: true,
      );
      return;
    }

    final results = _averageCalculator.secondairAverage(trim1, trim2, trim3);
    final annualAverage = results.elementAt(0);
    final neededInBEM = results.elementAt(1);

    bool alreadyPass = annualAverage >= 10.0;

    _showModernResultDialog(
      isSuccess: alreadyPass,
      title: 'النتيجة',
      score: annualAverage.toStringAsFixed(2),
      message: alreadyPass 
          ? 'يكفي أن تتحصل على معدل ${neededInBEM.toStringAsFixed(2)} في شهادة التعليم المتوسط لضمان النجاح.'
          : 'معدلك السنوي أقل من 10، يجب أن تتحصل على 10/20 في الشهادة للنجاح.',
    );
  }

  void _showModernResultDialog({
    required bool isSuccess,
    required String title,
    String? score,
    required String message,
    bool isError = false,
  }) {
    showCupertinoDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 400),
        tween: Tween(begin: 0.0, end: 1.0),
        curve: Curves.easeOutBack,
        builder: (context, value, child) => Transform.scale(
          scale: value,
          child: child,
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: CupertinoAlertDialog(
            title: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isError 
                        ? CupertinoColors.systemRed.withOpacity(0.1)
                        : (isSuccess ? CupertinoColors.activeGreen.withOpacity(0.1) : CupertinoColors.systemOrange.withOpacity(0.1)),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isError 
                        ? CupertinoIcons.exclamationmark_triangle_fill 
                        : (isSuccess ? CupertinoIcons.checkmark_circle_fill : CupertinoIcons.xmark_circle_fill),
                    size: 48,
                    color: isError 
                        ? CupertinoColors.systemRed 
                        : (isSuccess ? CupertinoColors.activeGreen : CupertinoColors.systemOrange),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'DroidArabicKufi',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            content: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (score != null) ...[
                    Text(
                      score,
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.w800,
                        color: isSuccess ? CupertinoColors.activeGreen : CupertinoColors.systemRed,
                        letterSpacing: -1,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'DroidArabicKufi',
                      fontSize: 16,
                      color: CupertinoColors.systemGrey,
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              CupertinoDialogAction(
                isDefaultAction: true,
                onPressed: () => Navigator.pop(context),
                child: Text(
                  'حسناً',
                  style: TextStyle(
                    fontFamily: 'DroidArabicKufi',
                    fontWeight: FontWeight.bold,
                    color: isSuccess ? CupertinoColors.activeGreen : CupertinoColors.activeBlue,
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

class CustomRangeTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) return newValue;
    final double? val = double.tryParse(newValue.text);
    if (val == null) return oldValue;
    if (val < 0) return const TextEditingValue(text: '0');
    if (val > 20) return const TextEditingValue(text: '20');
    return newValue;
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
