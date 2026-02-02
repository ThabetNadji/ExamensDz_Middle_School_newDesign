import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:myEduApp/View/calculator/bemAverage.dart';
import 'package:myEduApp/View/calculator/probaAverage.dart';
import 'package:myEduApp/View/calculator/secondairAverage.dart';
import '../main/app_colors.dart';

/// Modern calculators screen following Material 3 design principles
/// 
/// Displays available calculators with smooth animations and
/// professional styling for educational calculations.
class CalculatorsScreen extends StatefulWidget {
  const CalculatorsScreen({Key? key}) : super(key: key);

  @override
  State<CalculatorsScreen> createState() => _CalculatorsScreenState();
}

class _CalculatorsScreenState extends State<CalculatorsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final List<Animation<double>> _itemAnimations = [];
  final List<Animation<Offset>> _slideAnimations = [];

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    // Create staggered animations for each card
    for (int i = 0; i < 3; i++) {
      final double start = i * 0.15;
      final double end = start + 0.5;

      final fadeAnimation = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      );

      final slideAnimation = Tween<Offset>(
        begin: const Offset(0.3, 0),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        ),
      );

      _itemAnimations.add(fadeAnimation);
      _slideAnimations.add(slideAnimation);
    }

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: CupertinoPageScaffold(
      backgroundColor: AppColors.mainBackground, // Ultra dark
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.navBarBackground, // Slightly lighter
        border: null,
        middle: const Text(
          'حساب المعدلات',
          style: TextStyle(
            fontFamily: 'DroidArabicKufi',
            fontWeight: FontWeight.w600,
            color: CupertinoColors.white,
            decoration: TextDecoration.none,
          ),
        ),
      ),
      child: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Header section
                    _buildHeader(colorScheme),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildAnimatedCard(
                    context,
                    index: 0,
                    title: 'حساب معدل BEM',
                    subtitle: 'حساب معدل شهادة التعليم المتوسط',
                    imagePath: 'assets/images/calculator3.png',
                    gradientColors: [
                      const Color(0xFF667EEA),
                      const Color(0xFF764BA2),
                    ],
                    iconColor: const Color(0xFF667EEA),
                    onTap: () => _navigateToCalculator(
                      context,
                      bemAverage(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildAnimatedCard(
                    context,
                    index: 1,
                    title: 'حساب معدل الانقاذ',
                    subtitle: 'حساب المعدل السنوي و معدل الانقاذ',
                    imagePath: 'assets/images/management.png',
                    gradientColors: [
                      const Color(0xFFFA709A),
                      const Color(0xFFFEE140),
                    ],
                    iconColor: const Color(0xFFFA709A),
                    onTap: () => _navigateToCalculator(
                      context,
                      secondairAverage(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildAnimatedCard(
                    context,
                    index: 2,
                    title: 'حساب النقاط اللازمة',
                    subtitle: 'حساب النقاط المتبقية للنجاح',
                    imagePath: 'assets/images/idea.png',
                    gradientColors: [
                      const Color(0xFF30CFD0),
                      const Color(0xFF330867),
                    ],
                    iconColor: const Color(0xFF30CFD0),
                    onTap: () => _navigateToCalculator(
                      context,
                      probaAverage(),
                    ),
                  ),
                  const SizedBox(height: 20),
                ]),
              ),
            ),
          ],
        ),
      ),
    ));
  }

  Widget _buildHeader(ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              'اختر الحاسبة المناسبة',
              style: TextStyle(
                fontFamily: 'DroidArabicKufi',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colorScheme.primary,
                    colorScheme.primary.withOpacity(0.7),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.calculate_rounded,
                color: colorScheme.onPrimary,
                size: 24,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'احسب معدلاتك بسهولة ودقة',
          style: TextStyle(
            fontFamily: 'DroidArabicKufi',
            fontSize: 14,
            color: colorScheme.onSurfaceVariant,
          ),
          textDirection: TextDirection.rtl,
        ),
      ],
    );
  }

  Widget _buildAnimatedCard(
    BuildContext context, {
    required int index,
    required String title,
    required String subtitle,
    required String imagePath,
    required List<Color> gradientColors,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return FadeTransition(
      opacity: _itemAnimations[index],
      child: SlideTransition(
        position: _slideAnimations[index],
        child: _buildCalculatorCard(
          context,
          title: title,
          subtitle: subtitle,
          imagePath: imagePath,
          gradientColors: gradientColors,
          iconColor: iconColor,
          onTap: onTap,
        ),
      ),
    );
  }

  Widget _buildCalculatorCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String imagePath,
    required List<Color> gradientColors,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest.withOpacity(0.5),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: colorScheme.outlineVariant.withOpacity(0.5),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: iconColor.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              // Icon container with gradient
              Container(
                width: 64,
                height: 64,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: gradientColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: iconColor.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.calculate_rounded,
                      color: Colors.white,
                      size: 32,
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),
              // Text content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: 'DroidArabicKufi',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                        height: 1.3,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontFamily: 'DroidArabicKufi',
                        fontSize: 13,
                        color: colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // Arrow indicator
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 16,
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToCalculator(BuildContext context, Widget calculator) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => calculator,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;

          var tween = Tween(begin: begin, end: end).chain(
            CurveTween(curve: curve),
          );

          var offsetAnimation = animation.drive(tween);

          return SlideTransition(
            position: offsetAnimation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }
}