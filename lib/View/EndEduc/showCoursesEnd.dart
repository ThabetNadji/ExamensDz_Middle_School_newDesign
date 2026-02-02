import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'dart:ui';
import 'package:myEduApp/View/CourseProcessing/getCourses.dart';
import 'package:myEduApp/View/main/theme.dart';
import 'package:provider/provider.dart';
import 'package:back_button_interceptor/back_button_interceptor.dart';
import '../ad_helper/nativeAds.dart';
import '../main/app_colors.dart';

// Modern widget class
class ShowCoursesScreen extends StatefulWidget {
  final String years;
  final String courseName;
  final String sp;
  final String yearX;

  const ShowCoursesScreen({
    Key? key,
    required this.courseName,
    required this.years,
    required this.sp,
    required this.yearX,
  }) : super(key: key);

  @override
  State<ShowCoursesScreen> createState() => _ShowCoursesScreenState();
}

class _ShowCoursesScreenState extends State<ShowCoursesScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    BackButtonInterceptor.add(_handleBackButton);
    
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    
    _animationController.forward();
  }

  @override
  void dispose() {
    BackButtonInterceptor.remove(_handleBackButton);
    _animationController.dispose();
    super.dispose();
  }

  bool _handleBackButton(bool stopDefaultButtonEvent, RouteInfo info) {
    Navigator.pop(context);
    return true;
  }

  String get _certificateTitle {
    return widget.years == 'bem' ? 'شهادة التعليم المتوسط' : widget.years;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        final isDarkMode = themeProvider.getTheme() != ThemeData.light().copyWith();
        
        return Scaffold(
          backgroundColor: isDarkMode 
              ?  AppColors.mainBackground
              : const Color(0xFFF5F7FA),
          extendBodyBehindAppBar: true,
          appBar: _buildModernAppBar(isDarkMode),
          body: FadeTransition(
            opacity: _fadeAnimation,
            child: _buildBody(isDarkMode),
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildModernAppBar(bool isDarkMode) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDarkMode 
              ? Colors.white.withOpacity(0.1) 
              : Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(12),
          boxShadow: isDarkMode ? [] : [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: isDarkMode ? Colors.white : const Color(0xFF167F57),
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDarkMode
                ? [
                    const Color(0xFF1E1E1E),
                    const Color(0xFF2D2D2D),
                  ]
                : [
                    const Color(0xFF167F57),
                    const Color(0xFF1A9B6E),
                    const Color(0xFF20B985),
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      title: Text(
        '$_certificateTitle ${widget.yearX}',
        style: const TextStyle(
          fontFamily: 'DroidArabicKufi',
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildBody(bool isDarkMode) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              const SizedBox(height: 120),
              _buildHeaderCard(isDarkMode),
              const SizedBox(height: 24),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GetCourses(
              widget.courseName,
              widget.years,
              '',
              '',
              widget.sp,
              widget.yearX,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Column(
            children: [
              const SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: nativeAds(),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderCard(bool isDarkMode) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isDarkMode 
                ? Colors.black.withOpacity(0.3)
                : Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      /*  backgroundColor: CupertinoColors.black.withOpacity(0.8), // main page color
          navigationBar: CupertinoNavigationBar(
            backgroundColor: Color(0xFF1C1C1E).withOpacity(0.8), // nav bar color */
      child: Directionality(
  textDirection: TextDirection.rtl,
  child: Column(
    children: [
      _buildInfoRow(
        icon: Icons.menu_book_rounded,
        label: 'المادة',
        value: widget.courseName,
        isDarkMode: isDarkMode,
      ),
      const SizedBox(height: 16),
      Divider(
        color: isDarkMode 
            ? Colors.white.withOpacity(0.1)
            : Colors.grey.withOpacity(0.2),
        thickness: 1,
      ),
      const SizedBox(height: 16),
      _buildInfoRow(
        icon: Icons.school_rounded,
        label: 'الشهادة',
        value: _certificateTitle,
        isDarkMode: isDarkMode,
      ),
      const SizedBox(height: 16),
      Divider(
        color: isDarkMode 
            ? Colors.white.withOpacity(0.1)
            : Colors.grey.withOpacity(0.2),
        thickness: 1,
      ),
      const SizedBox(height: 16),
      _buildInfoRow(
        icon: Icons.calendar_today_rounded,
        label: 'الموسم الدراسي',
        value: widget.yearX,
        isDarkMode: isDarkMode,
      ),
    ],
  ),
),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    required bool isDarkMode,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDarkMode
                  ? [
                      const Color(0xFF2A2A2A),
                      const Color(0xFF353535),
                    ]
                  : [
                      const Color(0xFF167F57).withOpacity(0.1),
                      const Color(0xFF20B985).withOpacity(0.1),
                    ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: isDarkMode 
                ? const Color(0xFF20B985) 
                : const Color(0xFF167F57),
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'DroidArabicKufi',
                  fontSize: 12,
                  color: isDarkMode 
                      ? Colors.white.withOpacity(0.6)
                      : Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontFamily: 'DroidArabicKufi',
                  fontSize: 16,
                  color: isDarkMode ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// BACKWARD COMPATIBILITY: Old class name that wraps the new one
// ignore: camel_case_types
class showCoursesEnd extends StatelessWidget {
  final String years;
  final String courseName;
  final String sp;
  final String yearX;

  const showCoursesEnd(
    this.courseName,
    this.years,
    this.sp,
    this.yearX, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ShowCoursesScreen(
      courseName: courseName,
      years: years,
      sp: sp,
      yearX: yearX,
    );
  }
}