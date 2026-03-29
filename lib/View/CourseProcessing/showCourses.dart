import 'dart:ui';
import 'package:flutter/cupertino.dart'; // Added for iOS feel
import 'package:flutter/material.dart';
import 'package:myEduApp/View/CourseProcessing/readerTheme.dart';
import 'package:myEduApp/View/main/NetworkCheck.dart';
import 'package:myEduApp/View/main/devicesType.dart';
import 'package:myEduApp/View/main/theme.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import 'GradientSliverHeader.dart';
import '../ad_helper/nativeAds.dart';
import 'curvedPainter_.dart';
import 'getCourses.dart';
import '../PrimerAndSecondray/AsymmetricGlassBorderPainter.dart';

class ShowCourses extends StatefulWidget {
  final String years, courseName, level, sp;

  ShowCourses(this.courseName, this.years, this.level, this.sp);
  @override
  _ShowCoursesState createState() => _ShowCoursesState();
}

class _ShowCoursesState extends State<ShowCourses> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final NetworkCheck networkChecker = NetworkCheck();

  @override
  void initState() {
    _tabController = TabController(length: 4, vsync: this);
    super.initState();
  }

  void _showAlert(BuildContext context) {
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
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF167F57).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    CupertinoIcons.settings,
                    size: 32,
                    color: Color(0xFF167F57),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'إعدادات القارئ',
                  style: TextStyle(
                    fontFamily: 'DroidArabicKufi',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            content: Padding(
              padding: const EdgeInsets.only(top: 16),
              child: readerTheme(),
            ),
            actions: [
              CupertinoDialogAction(
                isDefaultAction: true,
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'تـم',
                  style: TextStyle(
                    fontFamily: 'DroidArabicKufi',
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF167F57),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(builder: (context, value, child) {
      bool isDark = value.getTheme().brightness == Brightness.dark;

      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        child: Scaffold(
          backgroundColor: isDark ? Colors.black : const Color(0xFFF2F2F7), // iOS Background Color
          body: DefaultTabController(
            length: 4,
            child: NestedScrollView(
            physics: const BouncingScrollPhysics(),
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                SliverPersistentHeader(
  pinned: true,
  delegate: GradientSliverHeader(
    expandedHeight: 200,
    topPadding: MediaQuery.of(context).padding.top,

    leading: IconButton(
      icon: const Icon(
        Icons.arrow_back_ios_new,
        color: Colors.white,
        size: 20,
      ),
      onPressed: () => Navigator.pop(context),
    ),

    largeTitle: Text(
      "${widget.courseName} ${widget.years}",
      style: const TextStyle(
        fontFamily: 'DroidArabicKufi',
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      textAlign: TextAlign.center,
    ),

    // 🔹 Small title (visible when collapsed)
    smallTitle: Text(
      "${widget.courseName} ${widget.years}",
      style: const TextStyle(
        fontFamily: 'DroidArabicKufi',
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    ),

    actions: IconButton(
      icon: const Icon(
        CupertinoIcons.settings,
        color: Colors.white,
      ),
      onPressed: () => _showAlert(context),
    ),

    bottom: Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TabBar(
        controller: _tabController,
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        labelColor: const Color(0xFF167F57),
        unselectedLabelColor: Colors.white.withOpacity(0.9),
        labelStyle: const TextStyle(
          fontFamily: 'DroidArabicKufi',
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: 'DroidArabicKufi',
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        tabs: const [
          Tab(text: "فصل 1"),
          Tab(text: "فصل 2"),
          Tab(text: "فصل 3"),
          Tab(text: "مرفقات"),
        ],
      ),
    ),
  ),
),
              ];
            },
            body: TabBarView(
              controller: _tabController,
              physics: const BouncingScrollPhysics(),
              children: [
                _buildCourseList('first_trim', 'قائمة الفروض و الإختبارات'),
                _buildCourseList('second_trim', 'قائمة الفروض و الإختبارات'),
                _buildCourseList('third_trim', 'قائمة الفروض و الإختبارات'),
                _buildCourseList('xmore', 'مراجع و ملخصات إضافية'),
              ],
            ),
          ),
        ),
      ),
    );
  });
}

  Widget _buildCourseList(String trim, String title) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'DroidArabicKufi',
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 15),
            _buildNetworkStatusCard(),
            const SizedBox(height: 10),
            // The actual data component
            GetCourses(widget.courseName, widget.years, trim, widget.level, widget.sp, ''),
            const SizedBox(height: 20),
            const nativeAds(),
          ],
        ),
      ),
    );
  }

  Widget _buildNetworkStatusCard() {
    return FutureBuilder(
      future: networkChecker.isInternet(),
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data.toString() == 'true') {
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                children: [
                  // Glass background
                  BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.greenAccent.withAlpha(15), 
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.12),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        textDirection: TextDirection.rtl,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.15),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              CupertinoIcons.info_circle_fill,
                              color: Colors.greenAccent,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              'لاستخدام التطبيق دون إنترنت، قم بتحميل المواضيع مسبقًا، ثم أوقف الاتصال بالإنترنت لعرض الملفات المحفوظة',
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                fontFamily: 'DroidArabicKufi',
                                fontSize: 13,
                                height: 1.5,
                                color: Theme.of(context).brightness == Brightness.dark 
                                  ? Colors.white 
                                  : Colors.black87,
                                fontWeight: FontWeight.normal,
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
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}