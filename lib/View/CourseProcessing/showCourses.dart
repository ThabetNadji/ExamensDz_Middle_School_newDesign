import 'package:flutter/cupertino.dart'; // Added for iOS feel
import 'package:flutter/material.dart';
import 'package:myEduApp/View/CourseProcessing/readerTheme.dart';
import 'package:myEduApp/View/main/NetworkCheck.dart';
import 'package:myEduApp/View/main/devicesType.dart';
import 'package:myEduApp/View/main/theme.dart';
import 'package:provider/provider.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import 'GradientSliverHeader.dart';
import '../ad_helper/nativeAds.dart';
import 'curvedPainter_.dart';
import 'getCourses.dart';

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
    QuickAlert.show(
        context: context,
        type: QuickAlertType.success,
        textColor: const Color(0xFF167F57),
        title: 'إعدادات قارئ الملفات',
        confirmBtnText: 'تم',
        confirmBtnColor: const Color(0xFF167F57),
        widget: readerTheme());
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(builder: (context, value, child) {
      bool isDark = value.getTheme().brightness == Brightness.dark;

      return Scaffold(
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

    // 🔹 Large title (visible when expanded)
    largeTitle: Text(
      "${widget.courseName} ${widget.years}",
      style: const TextStyle(
        fontFamily: 'Kufi',
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      textAlign: TextAlign.center,
    ),

    // 🔹 Small title (visible when collapsed)
    smallTitle: Text(
      widget.courseName,
      style: const TextStyle(
        fontFamily: 'Kufi',
        fontSize: 16,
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

    bottom: TabBar(
      controller: _tabController,
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      labelColor: const Color(0xFF167F57),
      unselectedLabelColor: Colors.white,
      tabs: const [
        Tab(text: "فصل 1"),
        Tab(text: "فصل 2"),
        Tab(text: "فصل 3"),
        Tab(text: "مرفقات"),
      ],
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
                fontFamily: 'Kufi',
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
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.green.withOpacity(0.3)),
            ),
            child: Column(
              children: [
                const Text(
                  'للعمل بدون إنترنت، قم بتحميل المواضيع أولاً ثم أوقف الاتصال لظهور الملفات المحفوظة',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontFamily: 'Kufi', fontSize: 12, color: Colors.green),
                ),
                curvedPainter_(),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}