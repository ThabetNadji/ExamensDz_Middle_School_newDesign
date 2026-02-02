import 'package:flutter/material.dart';
import 'package:myEduApp/View/main/theme.dart';
import 'package:provider/provider.dart';
import '../PrimerAndSecondray/listCoursesPrimer.dart';
import '../calculator/calculators_screen.dart';
import 'contactUs.dart';
import 'myhomePage2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
//import 'package:myEduApp/View/calculator/ListCoursesPrimer.dart';

/// iOS-style levels screen following Apple's Human Interface Guidelines
/// 
/// Features clean, minimal design with iOS-specific elements:
/// - Grouped list style with inset cards
/// - SF Pro font characteristics
/// - iOS navigation animations
/// - Haptic feedback (optional)

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const HomePage2(),
      const CalculatorsScreen(),
      const LevelsScreen(),
      ContactUsPage(),
    ];

    final List<String> titles = [
      'الرئيسية',
      'حساب المعدلات',
      'المستويات التعليمية',
      'تواصل معنا',
    ];

    return Consumer<ThemeProvider>(builder: (context, theme, child) {
      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        child: Scaffold(
          backgroundColor: AppColors.mainBackground, // Ultra dark
        body: IndexedStack(
          index: _selectedIndex,
          children: pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          backgroundColor: AppColors.navBarBackground, // Ultra dark black
          elevation: 0,
          selectedItemColor: Colors.orange,
          unselectedItemColor: Colors.white,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: const TextStyle(
            fontFamily: 'DroidArabicKufi',
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: const TextStyle(
            fontFamily: 'DroidArabicKufi',
            fontSize: 12,
          ),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'الرئيسية',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calculate_outlined),
              activeIcon: Icon(Icons.calculate),
              label: 'حساب المعدلات',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.school_outlined),
              activeIcon: Icon(Icons.school),
              label: 'المستويات',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.contact_support_outlined),
              activeIcon: Icon(Icons.contact_support),
              label: 'اتصال',
            ),
          ],
        ),
      ),
    );
  });
}
}


class LevelsScreen extends StatefulWidget {
  const LevelsScreen({Key? key}) : super(key: key);

  @override
  State<LevelsScreen> createState() => _LevelsScreenState();
}

class _LevelsScreenState extends State<LevelsScreen> {
  int? _pressedIndex;

  final List<Map<String, String>> _levels = [
    {'title': 'أولى متوسط', 'level': '2_Secondary', 'icon': '1️⃣'},
    {'title': 'الثانية متوسط', 'level': '2_Secondary', 'icon': '2️⃣'},
    {'title': 'الثالثة متوسط', 'level': '2_Secondary', 'icon': '3️⃣'},
    {'title': 'الرابعة متوسط', 'level': '2_Secondary', 'icon': '4️⃣'},
  ];

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.of(context).platformBrightness;
    final isDark = brightness == Brightness.dark;

    return CupertinoPageScaffold(
      backgroundColor: AppColors.mainBackground, // Ultra dark
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.navBarBackground, // Slightly lighter
        border: null,
        middle: const Text(
          'المستويات الدراسية',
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
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            // Header section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'اختر المستوى',
                      style: TextStyle(
                        fontFamily: 'DroidArabicKufi',
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? CupertinoColors.white
                            : CupertinoColors.black,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'اضغط للوصول إلى المحتوى التعليمي',
                      style: TextStyle(
                        fontFamily: 'DroidArabicKufi',
                        fontSize: 15,
                        color: isDark
                            ? CupertinoColors.systemGrey
                            : CupertinoColors.systemGrey,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
              ),
            ),

            // Levels list
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: _buildIOSGroupedList(isDark),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIOSGroupedList(bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? CupertinoColors.darkBackgroundGray
            : CupertinoColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: List.generate(
          _levels.length,
          (index) {
            final isFirst = index == 0;
            final isLast = index == _levels.length - 1;
            final level = _levels[index];

            return _buildIOSListItem(
              level: level,
              index: index,
              isFirst: isFirst,
              isLast: isLast,
              isDark: isDark,
            );
          },
        ),
      ),
    );
  }

  Widget _buildIOSListItem({
    required Map<String, String> level,
    required int index,
    required bool isFirst,
    required bool isLast,
    required bool isDark,
  }) {
    final isPressed = _pressedIndex == index;

    return GestureDetector(
      onTapDown: (_) {
        setState(() => _pressedIndex = index);
        // Add haptic feedback (requires haptic_feedback package)
        // HapticFeedback.selectionClick();
      },
      onTapUp: (_) {
        setState(() => _pressedIndex = null);
      },
      onTapCancel: () {
        setState(() => _pressedIndex = null);
      },
      onTap: () {
        _navigateToLevel(level);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: isPressed
              ? (isDark
                  ? CupertinoColors.systemGrey6.darkColor
                  : CupertinoColors.systemGrey6)
              : Colors.transparent,
          borderRadius: BorderRadius.vertical(
            top: isFirst ? const Radius.circular(12) : Radius.zero,
            bottom: isLast ? const Radius.circular(12) : Radius.zero,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                textDirection: TextDirection.rtl,
                children: [
                  // Icon
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          _getGradientColors(index)[0],
                          _getGradientColors(index)[1],
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        level['icon']!,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  
                  // Title
                  Expanded(
                    child: Text(
                      level['title']!,
                      style: TextStyle(
                        fontFamily: 'DroidArabicKufi',
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? CupertinoColors.white
                            : CupertinoColors.black,
                        letterSpacing: -0.41,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                  
                  // Chevron
                  Icon(
                    CupertinoIcons.chevron_back,
                    size: 20,
                    color: isDark
                        ? CupertinoColors.systemGrey
                        : CupertinoColors.systemGrey3,
                  ),
                ],
              ),
            ),
            
            // Divider (except for last item)
            if (!isLast)
              Padding(
                padding: const EdgeInsets.only(right: 60),
                child: Container(
                  height: 0.5,
                  color: isDark
                      ? CupertinoColors.systemGrey4.darkColor
                      : CupertinoColors.separator,
                ),
              ),
          ],
        ),
      ),
    );
  }

  List<Color> _getGradientColors(int index) {
    final gradients = [
      [const Color(0xFF007AFF), const Color(0xFF5AC8FA)], // Blue
      [const Color(0xFFFF9500), const Color(0xFFFFCC00)], // Orange
      [const Color(0xFFAF52DE), const Color(0xFF5856D6)], // Purple
      [const Color(0xFFFF2D55), const Color(0xFFFF375F)], // Red
    ];
    return gradients[index % gradients.length];
  }

  void _navigateToLevel(Map<String, String> level) {
    Navigator.of(context).push(
      CupertinoPageRoute(
        builder: (context) => ListCoursesPrimer(
          level['title']!,
          level['level']!,
        ),
      ),
    );
  }
}
