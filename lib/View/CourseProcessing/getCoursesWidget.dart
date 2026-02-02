import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myEduApp/View/Buttons/courseContentButton.dart';
import 'package:myEduApp/View/Buttons/courseContentButtonMore.dart';
import 'package:myEduApp/View/PDFreader/Viewpdf.dart';
import 'dart:ui';
import 'package:flutter/cupertino.dart';

class GetCoursesWidget extends StatefulWidget {
  final String subject, years, tri, level, speciality, yearX;

  const GetCoursesWidget({
    Key? key,
    required this.subject,
    required this.years,
    required this.tri,
    required this.level,
    required this.speciality,
    required this.yearX,
  }) : super(key: key);

  @override
  _GetCoursesWidgetState createState() => _GetCoursesWidgetState();
}

class _GetCoursesWidgetState extends State<GetCoursesWidget>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  final List<Animation<double>> _fadeAnimations = [];
  final List<Animation<Offset>> _slideAnimations = [];
  
  bool _homeworkExpanded = false;
  bool _examsExpanded = false;
  
  // Cache futures to prevent rebuilding on setState
  late Future<ListResult> _homeworkFuture;
  late Future<ListResult> _examsFuture;
  late Future<ListResult> _generalCoursesFuture;
  late Future<ListResult> _endYearCoursesFuture;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _setupAnimations();
    _animationController.forward();
    
    // Initialize futures once
    _homeworkFuture = _getHomework();
    _examsFuture = _getExams();
    _generalCoursesFuture = _getGeneralCourses();
    _endYearCoursesFuture = _getEndYearCourses();
  }

  void _setupAnimations() {
    for (int i = 0; i < 3; i++) {
      final double start = i * 0.15;
      final double end = (start + 0.5).clamp(0.0, 1.0);

      _fadeAnimations.add(Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      ));

      _slideAnimations.add(Tween<Offset>(
        begin: const Offset(0, 0.15),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        ),
      ));
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<ListResult> _getHomework() {
    return FirebaseStorage.instance
        .ref('${widget.level}/${widget.years}/${widget.subject}/${widget.tri}/devoires')
        .listAll();
  }

  Future<ListResult> _getExams() {
    return FirebaseStorage.instance
        .ref('${widget.level}/${widget.years}/${widget.subject}/${widget.tri}/examens')
        .listAll();
  }

  Future<ListResult> _getGeneralCourses() {
    return FirebaseStorage.instance
        .ref('${widget.level}/${widget.years}/${widget.subject}/${widget.tri}')
        .listAll();
  }

  Future<ListResult> _getEndYearCourses() {
    return FirebaseStorage.instance
        .ref('${widget.years}/${widget.yearX}/${widget.subject}')
        .listAll();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Use simple list for BEM (where yearX is present) or for specific trim types
    if (widget.tri != 'xmore' && widget.yearX.isEmpty) {
      return Column(
        children: [
          FadeTransition(
            opacity: _fadeAnimations[0],
            child: SlideTransition(
              position: _slideAnimations[0],
              child: _buildExpandableSection(
                context,
                'الفروض',
                CupertinoIcons.doc_text_fill,
                _homeworkFuture,
                _homeworkExpanded,
                (expanded) => setState(() => _homeworkExpanded = expanded),
                isDark,
                0,
              ),
            ),
          ),
          const SizedBox(height: 12),
          FadeTransition(
            opacity: _fadeAnimations[1],
            child: SlideTransition(
              position: _slideAnimations[1],
              child: _buildExpandableSection(
                context,
                'الإختبارات',
                CupertinoIcons.checkmark_seal_fill,
                _examsFuture,
                _examsExpanded,
                (expanded) => setState(() => _examsExpanded = expanded),
                isDark,
                1,
              ),
            ),
          ),
        ],
      );
    } else {
      return FadeTransition(
        opacity: _fadeAnimations[0],
        child: SlideTransition(
          position: _slideAnimations[0],
          child: _buildSimpleList(context, isDark),
        ),
      );
    }
  }

  Widget _buildExpandableSection(
    BuildContext context,
    String title,
    IconData icon,
    Future<ListResult> future,
    bool isExpanded,
    Function(bool) onToggle,
    bool isDark,
    int sectionIndex,
  ) {
    return FutureBuilder<ListResult>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingCard(isDark);
        }

        if (!snapshot.hasData || snapshot.data!.items.isEmpty) {
          return const SizedBox.shrink();
        }

        final items = snapshot.data!.items.reversed.toList();

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: isDark ? CupertinoColors.systemGrey6.darkColor : CupertinoColors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () => onToggle(!isExpanded),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: CupertinoColors.activeBlue.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          icon,
                          color: CupertinoColors.activeBlue,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '$title (${items.length})',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            fontFamily: 'DroidArabicKufi',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isDark ? CupertinoColors.white : CupertinoColors.black,
                          ),
                        ),
                      ),
                      AnimatedRotation(
                        turns: isExpanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: Icon(
                          CupertinoIcons.chevron_down,
                          color: CupertinoColors.systemGrey,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              AnimatedCrossFade(
                firstChild: const SizedBox.shrink(),
                secondChild: Container(
                  padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
                  child: Column(
                    children: items.asMap().entries.map((entry) {
                      int idx = entry.key + 1;
                      Reference ref = entry.value;
                      return _buildFileCard(
                        context,
                        idx,
                        ref,
                        isDark,
                      );
                    }).toList(),
                  ),
                ),
                crossFadeState: isExpanded
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 300),
                sizeCurve: Curves.easeInOut,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFileCard(
    BuildContext context,
    int index,
    Reference ref,
    bool isDark,
  ) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: CourseContentButton(
        Viewpdf(
          ref.getDownloadURL(),
          index.toString(),
          widget.tri,
          widget.level,
          widget.years,
          widget.subject,
          ref.fullPath,
        ),
        widget.years == 'bem' ? ref.name : index.toString(),
        '',
        ref.fullPath,
      ),
    );
  }

  Widget _buildSimpleList(BuildContext context, bool isDark) {
    final future = widget.yearX.isNotEmpty ? _endYearCoursesFuture : _generalCoursesFuture;

    return FutureBuilder<ListResult>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingCard(isDark);
        }

        if (!snapshot.hasData || snapshot.data!.items.isEmpty) {
          return Center(
  child: Container(
    margin: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.2),
                Colors.white.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Animated empty icon
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      CupertinoColors.systemGrey.withOpacity(0.2),
                      CupertinoColors.systemGrey.withOpacity(0.1),
                    ],
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: CupertinoColors.systemGrey.withOpacity(0.3),
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  Icons.folder_open_rounded,
                  size: 56,
                  color: CupertinoColors.systemGrey.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 24),
              
              // Title
              const Text(
                'لا توجد ملفات',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'DroidArabicKufi',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2C3E50),
                ),
              ),
              const SizedBox(height: 12),
              
              // Description
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: Text(
                  'لا توجد ملفات متاحة في الوقت الحالي',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'DroidArabicKufi',
                    fontSize: 14,
                    color: CupertinoColors.systemGrey,
                    height: 1.5,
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
        }

        return Column(
          children: snapshot.data!.items.asMap().entries.map((entry) {
            int idx = entry.key + 1;
            Reference ref = entry.value;
            final pdfURL = ref.getDownloadURL();

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: widget.tri == 'xmore'
                  ? CourseContentButtonMore(
                      Viewpdf(pdfURL, ref.fullPath, widget.tri, widget.level,
                          widget.years, widget.subject, ref.fullPath),
                      widget.years == 'bem' ? ref.name : ref.fullPath.split("/").last,
                    )
                  : CourseContentButton(
                      Viewpdf(pdfURL, idx.toString(), widget.tri, widget.level,
                          widget.years, widget.subject, ref.fullPath),
                      widget.years == 'bem' ? ref.name : idx.toString(),
                      '',
                      '',
                    ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildLoadingCard(bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? CupertinoColors.systemGrey6.darkColor : CupertinoColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Center(
        child: CupertinoActivityIndicator(radius: 12),
      ),
    );
  }
}