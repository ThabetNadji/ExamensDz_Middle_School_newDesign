import '../ad_helper/nativeAds.dart';
import 'GlassInfoRow.dart';
import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../main/app_colors.dart';
import 'package:myEduApp/View/main/theme.dart';
import 'package:provider/provider.dart';
import 'package:myEduApp/View/CourseProcessing/showCourses.dart';
import 'package:myEduApp/View/EndEduc/showCoursesEnd.dart';
import '../ad_helper/nativeAds.dart';
import 'GlassInfoRow.dart';
import 'dart:ui';
//import 'AsymmetricGlassBorderPainter.dart';

class ListCoursesPrimer extends StatefulWidget {
  final String years, level;
  const ListCoursesPrimer(this.years, this.level, {Key? key}) : super(key: key);

  @override
  _ListCoursesPrimerState createState() => _ListCoursesPrimerState();
}

class _ListCoursesPrimerState extends State<ListCoursesPrimer>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final List<Animation<double>> _fadeAnimations = [];
  final List<Animation<Offset>> _slideAnimations = [];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _setupAnimations();
  }

  void _setupAnimations() {
    for (int i = 0; i < 12; i++) {
      final double start = i * 0.1;
      final double end = (start + 0.6).clamp(0.0, 1.0);

      _fadeAnimations.add(Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      ));

      _slideAnimations.add(Tween<Offset>(
        begin: const Offset(0, 0.2),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        ),
      ));
    }
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _showAlert2(BuildContext context) {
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
                    color: CupertinoColors.systemRed.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    CupertinoIcons.exclamationmark_triangle_fill,
                    size: 48,
                    color: CupertinoColors.systemRed,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'تنبيـــه',
                  style: TextStyle(
                    fontFamily: 'DroidArabicKufi',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            content: const Padding(
              padding: EdgeInsets.only(top: 12),
              child: Text(
                'قم بإختيار السنة التي تريد عرض مواضيعها',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'DroidArabicKufi',
                  fontSize: 15,
                  color: CupertinoColors.systemGrey,
                ),
              ),
            ),
            actions: [
              CupertinoDialogAction(
                isDefaultAction: true,
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'حسناً',
                  style: TextStyle(
                    fontFamily: 'DroidArabicKufi',
                    fontWeight: FontWeight.bold,
                    color: CupertinoColors.activeBlue,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleSubjectTap(BuildContext context, String courseName) {
    // Exact logic from CustomBTN
    const String yearX = ''; // Default in this view
    const String sp = '';   // Default in this view

    if (yearX == '' && widget.years == 'bem') {
      _showAlert2(context);
    } else {
      if (widget.years == 'bem') {
        Navigator.push(
          context,
          CupertinoPageRoute(
            builder: (BuildContext context) =>
                showCoursesEnd(courseName, widget.years, sp, yearX),
          ),
        );
      } else {
        Navigator.push(
          context,
          CupertinoPageRoute(
            builder: (BuildContext context) =>
                ShowCourses(courseName, widget.years, widget.level, sp),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Consumer<ThemeProvider>(
      builder: (context, value, child) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.dark,
          ),
          child: CupertinoPageScaffold(
          backgroundColor: isDark ? AppColors.mainBackground : const Color(0xFFF2F2F7),
          navigationBar: CupertinoNavigationBar(
            backgroundColor: isDark ? AppColors.navBarBackground : const Color(0xFFF2F2F7).withOpacity(0.8),
            border: null,
            middle: Text(
              widget.years,
              style: TextStyle(
                fontFamily: 'DroidArabicKufi',
                fontWeight: FontWeight.w600,
                color: isDark ? CupertinoColors.white : CupertinoColors.black,
                decoration: TextDecoration.none,
              ),
            ),
            previousPageTitle: '',
          ),
          child: SafeArea(
            bottom: false,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: _buildHeaderInfo(isDark),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverToBoxAdapter(
                    child: _buildSectionTitle(isDark),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.5,
                    ),
                    delegate: SliverChildListDelegate(_getSubjectCards(context)),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 32)),
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: nativeAds(),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 40)),
              ],
            ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeaderInfo(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        /* color: isDark
            ? CupertinoColors.systemGrey6.darkColor
            : CupertinoColors.white, */
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: GlassInfoRow(),
    );
  }

  Widget _buildSectionTitle(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        
        
      ],
    );
  }

  List<Widget> _getSubjectCards(BuildContext context) {
    final List<Map<String, dynamic>> subjects = [
      {'name': 'لغة عربية', 'icon': Icons.auto_stories, 'color': CupertinoColors.systemBlue},
      {'name': 'رياضيات', 'icon': Icons.calculate, 'color': CupertinoColors.systemOrange},
      {
        'name': widget.level == '2_Secondary' ? 'علوم الطبيعة' : 'تربية علمية',
        'icon': Icons.biotech,
        'color': CupertinoColors.systemGreen,
      },
      {'name': ' إسلامية', 'icon': Icons.brightness_low_outlined, 'color': CupertinoColors.systemYellow},
      {'name': 'تربية مدنية', 'icon': Icons.account_balance_outlined, 'color': CupertinoColors.systemIndigo},
    ];

    if (widget.level == '2_Secondary') {
      subjects.add({'name': 'إعلام آلي', 'icon': Icons.computer, 'color': CupertinoColors.systemTeal});
    } else if (widget.years == 'الثانية إبتدائي' || widget.years == 'الثالثة إبتدائي') {
      subjects.add({'name': 'فرنسية', 'icon': Icons.language, 'color': CupertinoColors.systemBlue});
    }

    if (widget.years == 'الرابعة إبتدائي' ||
        widget.years == 'الخامسة إبتدائي' ||
        widget.years == 'الثالثة إبتدائي' ||
        widget.level == '2_Secondary') {
      subjects.add({'name': 'إجتماعيات', 'icon': Icons.explore, 'color': CupertinoColors.systemBrown});
    }

    if (widget.years == 'الرابعة إبتدائي' ||
        widget.years == 'الخامسة إبتدائي' ||
        widget.level == '2_Secondary') {
      if (!subjects.any((s) => s['name'] == 'فرنسية')) {
        subjects.add({'name': 'فرنسية', 'icon': Icons.language, 'color': CupertinoColors.systemBlue});
      }
    }

    if (widget.level == '2_Secondary') {
      subjects.add({'name': 'إنجليزية', 'icon': Icons.g_translate_sharp, 'color': CupertinoColors.systemPink});
      subjects.add({'name': 'فيزياء', 'icon': Icons.science_outlined, 'color': CupertinoColors.systemPurple});
    }

  return List.generate(subjects.length, (index) {
    final subject = subjects[index];
    return FadeTransition(
    opacity: _fadeAnimations[index % 12],
    child: SlideTransition(
      position: _slideAnimations[index % 12],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => _handleSubjectTap(context, subject['name']),
            child: Stack(
              children: [
                // Frosted glass background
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
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: (subject['color'] as Color).withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            subject['icon'],
                            color: subject['color'],
                            size: 24,
                          ),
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
          ),
        ),
      ),
    ),
  );
});

  }

  Widget _buildIOSSubjectCard(
      BuildContext context, String name, IconData icon, int index) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? CupertinoColors.systemGrey6.darkColor
            : CupertinoColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: () => _handleSubjectTap(context, name),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _getIconColor(index).withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: _getIconColor(index),
                  size: 26,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'DroidArabicKufi',
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: isDark ? CupertinoColors.white : CupertinoColors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getIconColor(int index) {
    final colors = [
      CupertinoColors.systemBlue,
      CupertinoColors.systemOrange,
      CupertinoColors.systemGreen,
      CupertinoColors.systemIndigo,
      CupertinoColors.systemRed,
      CupertinoColors.systemTeal,
      CupertinoColors.systemPurple,
      CupertinoColors.systemPink,
    ];
    return colors[index % colors.length];
  }
}
