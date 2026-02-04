import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myEduApp/View/main/theme.dart';
import 'package:provider/provider.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import '../ad_helper/nativeAds.dart';
import '../PrimerAndSecondray/AsymmetricGlassBorderPainter.dart';
import '../EndEduc/showCoursesEnd.dart';
import 'dart:ui';
import '../main/app_colors.dart';

class listCoursesBem extends StatefulWidget {
  final String years, level;
  listCoursesBem(this.years, this.level);
  @override
  _ListCoursesPrimerState createState() => _ListCoursesPrimerState();
}

class _ListCoursesPrimerState extends State<listCoursesBem>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final List<Animation<double>> _fadeAnimations = [];
  final List<Animation<Offset>> _slideAnimations = [];

  String yearX = '';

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
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) => const SizedBox(),
      transitionBuilder: (context, anim1, anim2, child) {
        final curve = Curves.easeOutBack.transform(anim1.value);
        return Stack(
          children: [
            // Full screen blur effect
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 5 * anim1.value, 
                  sigmaY: 5 * anim1.value
                ),
                child: Container(color: Colors.transparent),
              ),
            ),
            // The Dialog
            Transform.scale(
              scale: curve,
              child: Opacity(
                opacity: anim1.value,
            child: AlertDialog(
              backgroundColor: Colors.transparent,
              contentPadding: EdgeInsets.zero,
              content: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.15),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Icon Header
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.calendar_month_rounded,
                            color: Colors.orange,
                            size: 44,
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Title
                        const Text(
                          'تنبيه',
                          style: TextStyle(
                            fontFamily: 'DroidArabicKufi',
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Message
                        const Text(
                          'من فضلك، قم باختيار السنة الدراسية أولاً لعرض المواضيع الخاصة بها.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'DroidArabicKufi',
                            fontSize: 14,
                            color: Colors.white70,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 28),
                        // Button
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          onPressed: () => Navigator.pop(context),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Colors.orange, Color(0xFFFF9800)],
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.orange.withOpacity(0.35),
                                  blurRadius: 15,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: const Text(
                              'حسناً',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'DroidArabicKufi',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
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
        );
      },
    );
  }

  void _handleSubjectTap(BuildContext context, String courseName) {
    if (yearX == '') {
      _showAlert2(context);
    } else {
      Navigator.push(
        context,
        CupertinoPageRoute(
          builder: (BuildContext context) =>
              showCoursesEnd(courseName, widget.years, '', yearX),
        ),
      );
    }
  }

  // and set ads
  List<String> bemYears = <String>[
    '2023',
    '2022',
    '2021',
    '2020',
    '2019',
    '2018',
    '2017',
    '2016',
    '2015',
    '2014',
    '2013',
    '2012',
    '2011'
  ];
  @override
  Widget build(BuildContext context) {
    if (_fadeAnimations.isEmpty) _setupAnimations();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final List<Map<String, dynamic>> subjects = [
      {'name': 'لغة عربية', 'icon': Icons.auto_stories, 'color': CupertinoColors.systemBlue},
      {'name': 'رياضيات', 'icon': Icons.calculate, 'color': CupertinoColors.systemOrange},
      {'name': 'علوم الطبيعة', 'icon': Icons.biotech_sharp, 'color': CupertinoColors.systemGreen},
      {'name': ' إسلامية', 'icon': Icons.brightness_low_outlined, 'color': CupertinoColors.systemYellow},
      {'name': 'تربية مدنية', 'icon': Icons.account_balance_outlined, 'color': CupertinoColors.systemIndigo},
      {'name': 'إجتماعيات', 'icon': Icons.explore, 'color': CupertinoColors.systemBrown},
      {'name': 'فرنسية', 'icon': Icons.language, 'color': CupertinoColors.systemBlue},
      {'name': 'إنجليزية', 'icon': Icons.g_translate_sharp, 'color': CupertinoColors.systemPink},
      {'name': 'فيزياء', 'icon': Icons.science_outlined, 'color': CupertinoColors.systemPurple},
    ];

    return Consumer<ThemeProvider>(
      builder: (context, theme, child) {
        return CupertinoPageScaffold(
          backgroundColor: AppColors.mainBackground, // main page color
          navigationBar: CupertinoNavigationBar(
            backgroundColor: AppColors.navBarBackground, // nav bar color
            border: null,
            middle: Text(
              widget.years == 'bem' ? 'شهادة التعليم المتوسط' : widget.years,
              style: const TextStyle(
                fontFamily: 'DroidArabicKufi',
                fontWeight: FontWeight.w600,
                color: CupertinoColors.white,
                decoration: TextDecoration.none,
              ),
            ),
          ),
          child: SafeArea(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                // Year Selection Header
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: _buildYearSelector(isDark),
                  ),
                ),

                // Subjects Grid (First 8 items)
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.5,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final subject = subjects[index];
                        return FadeTransition(
                          opacity: _fadeAnimations[index % 12],
                          child: SlideTransition(
                            position: _slideAnimations[index % 12],
                            child: _buildGlassSubjectCard(context, subject),
                          ),
                        );
                      },
                      childCount: subjects.length - 1,
                    ),
                  ),
                ),

                // Last Subject (Full Width)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: FadeTransition(
                      opacity: _fadeAnimations[(subjects.length - 1) % 12],
                      child: SlideTransition(
                        position: _slideAnimations[(subjects.length - 1) % 12],
                        child: SizedBox(
                          height: (MediaQuery.of(context).size.width - 44) / 2 / 1.5,
                          child: _buildGlassSubjectCard(context, subjects.last, centered: true),
                        ),
                      ),
                    ),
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
        );
      },
    );
  }

  Widget _buildYearSelector(bool isDark) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Material(
          type: MaterialType.transparency,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
          ),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              const Text(
                'اختر السنة',
                style: TextStyle(
                  fontFamily: 'DroidArabicKufi',
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    dropdownColor: const Color(0xFF2C2C2E),
                    borderRadius: BorderRadius.circular(16),
                    icon: const Icon(
                      Icons.unfold_more_rounded,
                      color: Colors.orange,
                      size: 20,
                    ),
                    value: yearX.isEmpty ? null : yearX,
                    hint: const Text(
                      'اختر السنة التعليمية',
                      style: TextStyle(
                        fontFamily: 'DroidArabicKufi',
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                      textAlign: TextAlign.right,
                    ),
                    onChanged: (String? newVal) {
                      setState(() {
                        yearX = newVal ?? '';
                      });
                    },
                    items: bemYears.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              value,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.8,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.orange.withOpacity(0.8),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.orange.withOpacity(0.4),
                                    blurRadius: 4,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

  Widget _buildGlassSubjectCard(BuildContext context, Map<String, dynamic> subject, {bool centered = false}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: () => _handleSubjectTap(context, subject['name']),
        child: Stack(
          children: [
            // Glass background
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                padding: const EdgeInsets.all(12),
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
                  mainAxisAlignment: centered ? MainAxisAlignment.center : MainAxisAlignment.start,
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
                    const SizedBox(width: 12),
                    centered 
                    ? Text(
                        subject['name'],
                        style: const TextStyle(
                          fontSize: 13,
                          fontFamily: 'DroidArabicKufi',
                          fontWeight: FontWeight.bold,
                          color: CupertinoColors.white,
                          decoration: TextDecoration.none,
                          height: 1.2,
                        ),
                      )
                    : Expanded(
                      child: Text(
                        subject['name'],
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontSize: 13,
                          fontFamily: 'DroidArabicKufi',
                          fontWeight: FontWeight.bold,
                          color: CupertinoColors.white,
                          decoration: TextDecoration.none,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Border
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
