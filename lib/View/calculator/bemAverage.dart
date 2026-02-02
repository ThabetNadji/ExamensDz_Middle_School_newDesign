import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
import 'package:get/get.dart';
import 'package:myEduApp/Controller/GetConroller.dart';
import '../../Services/averageCalculator.dart';
import '../ad_helper/interstitialAds.dart';
import '../ad_helper/nativeAds.dart';
import 'subjectsToChoice.dart';
import '../main/app_colors.dart';

class bemAverage extends StatefulWidget {
  const bemAverage({Key? key}) : super(key: key);

  @override
  State<bemAverage> createState() => _bemAverageState();
}

class _bemAverageState extends State<bemAverage> with TickerProviderStateMixin {
  final GetController gc = Get.put(GetController());
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  final arabController = TextEditingController();
  final mathController = TextEditingController();
  final hestoController = TextEditingController();
  final scienceController = TextEditingController();
  final phyController = TextEditingController();
  final frController = TextEditingController();
  final engController = TextEditingController();
  final islmController = TextEditingController();
  final civilController = TextEditingController();
  final amzghController = TextEditingController();
  final sportController = TextEditingController();
  final artController = TextEditingController();

  final interstitlaAds _interstitialAds = interstitlaAds();
  late AnimationController _listController;

  @override
  void initState() {
    super.initState();
    _listController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _listController.forward();
  }

  @override
  void dispose() {
    _listController.dispose();
    arabController.dispose();
    mathController.dispose();
    hestoController.dispose();
    scienceController.dispose();
    phyController.dispose();
    frController.dispose();
    engController.dispose();
    islmController.dispose();
    civilController.dispose();
    amzghController.dispose();
    sportController.dispose();
    artController.dispose();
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
          'حساب معدل BEM',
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
                // Selection area
                Container(
                  height: 80,
                  decoration: BoxDecoration(
                    color: isDark ? CupertinoColors.systemGrey6.darkColor : Colors.white,
                    borderRadius: BorderRadius.circular(35),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: subjectToChoise(),
                ),
                const SizedBox(height: 16),
                const nativeAds(),
                const SizedBox(height: 16),
                
                // Form
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _buildAnimatedCard(0, 'لغة عربية', Icons.auto_stories, arabController, '5'),
                      _buildAnimatedCard(1, 'رياضيات', Icons.calculate, mathController, '4'),
                      _buildAnimatedCard(2, 'إجتماعيات', Icons.explore, hestoController, '3'),
                      _buildAnimatedCard(3, 'علوم طبيعية', Icons.biotech_sharp, scienceController, '2'),
                      _buildAnimatedCard(4, 'فيزياء', Icons.science_outlined, phyController, '2'),
                      _buildAnimatedCard(5, 'فرنسية', Icons.language, frController, '3'),
                      _buildAnimatedCard(6, 'إنجليزية', Icons.g_translate_sharp, engController, '2'),
                      _buildAnimatedCard(7, 'إسلامية', Icons.brightness_low_outlined, islmController, '2'),
                      _buildAnimatedCard(8, 'تربية مدنية', Icons.account_balance_outlined, civilController, '1'),
                      
                      // Optional subjects
                      GetBuilder<GetController>(
                        builder: (gc) => Visibility(
                          visible: gc.isCheckedAmazighe,
                          child: _buildAnimatedCard(9, 'لغة أمازيغية', Icons.admin_panel_settings_sharp, amzghController, '2'),
                        ),
                      ),
                      GetBuilder<GetController>(
                        builder: (gc) => Visibility(
                          visible: gc.isCheckedSport,
                          child: _buildAnimatedCard(10, 'تربية بدنية', Icons.sports_score, sportController, '1'),
                        ),
                      ),
                      GetBuilder<GetController>(
                        builder: (gc) => Visibility(
                          visible: gc.isCheckedArt,
                          child: _buildAnimatedCard(11, 'تربية فنية', Icons.art_track, artController, '1'),
                        ),
                      ),
                    ],
                  ),
                ),
                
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

  Widget _buildAnimatedCard(int index, String name, IconData icon, TextEditingController controller, String coe) {
    return AnimatedBuilder(
      animation: _listController,
      builder: (context, child) {
        final double animationStart = index * 0.05;
        final double animationEnd = (animationStart + 0.4).clamp(0.0, 1.0);
        final Animation<double> animation = CurvedAnimation(
          parent: _listController,
          curve: Interval(animationStart, animationEnd, curve: Curves.easeOutCubic),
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
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      // Icon and Name
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(icon, color: Colors.orange, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          name,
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
                      
                      // Input
                      SizedBox(
                        width: 80,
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
                            color: Colors.black.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.1),
                              width: 1,
                            ),
                          ),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: CupertinoColors.white,
                            decoration: TextDecoration.none,
                            fontFamily: 'monospace',
                          ),
                        ),
                      ),
                      
                      const SizedBox(width: 12),
                      
                      // Coefficient
                      Container(
                        width: 36,
                        height: 36,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: CupertinoColors.activeGreen.withOpacity(0.1),
                          border: Border.all(
                            color: CupertinoColors.activeGreen.withOpacity(0.4),
                          ),
                        ),
                        child: Text(
                          coe,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: CupertinoColors.activeGreen,
                            decoration: TextDecoration.none,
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
          'احسب المعدل',
          style: TextStyle(
            fontFamily: 'DroidArabicKufi',
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 18,
          ),
        ),
        onPressed: _calculateAverage,
      ),
    );
  }

  void _calculateAverage() {
    final averageCalculator _calc = averageCalculator();
    
    double parse(String text) => double.tryParse(text) ?? 0.0;

    double average = 0;
    bool somethingWrong = false;

    try {
      average = _calc.averageCalculator_(
        parse(arabController.text),
        parse(mathController.text),
        parse(hestoController.text),
        parse(scienceController.text),
        parse(phyController.text),
        parse(islmController.text),
        parse(civilController.text),
        parse(engController.text),
        parse(frController.text),
        gc.isCheckedSport ? parse(sportController.text) : 0.0,
        gc.isCheckedArt ? parse(artController.text) : 0.0,
        gc.isCheckedAmazighe ? parse(amzghController.text) : 0.0,
      );
    } catch (e) {
      somethingWrong = true;
      _showModernResultDialog(
        isSuccess: false,
        title: 'خطأ في البيانات',
        message: 'تأكد من إدخال جميع العلامات بشكل صحيح (بين 0 و 20)',
        isError: true,
      );
    }

    if (!somethingWrong) {
      bool isSuccess = average >= 10.0;
      _showModernResultDialog(
        isSuccess: isSuccess,
        title: 'معدل شهادة التعليم المتوسط',
        score: average.toStringAsFixed(2),
        message: isSuccess ? "ناجح، ألف مبروك!" : "حظ موفق في قادم المواعيد",
      );
    }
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
    
    final double? value = double.tryParse(newValue.text);
    if (value == null) return oldValue;
    
    if (value < 0) return const TextEditingValue(text: '0');
    if (value > 20) return const TextEditingValue(text: '20');
    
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
