import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:myEduApp/View/main/timeRemaing.dart';
import 'package:url_launcher/url_launcher.dart';
import 'cardHomeWidgetDark.dart';

class HomePage2 extends StatefulWidget {
  const HomePage2({Key? key}) : super(key: key);

  @override
  State<HomePage2> createState() => _HomePage2State();
}

class _HomePage2State extends State<HomePage2> {
  String now = DateTime.now().year.toString();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.mainBackground, // Ultra dark
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.navBarBackground, // Slightly lighter
        border: null,
        middle: const Text(
          'الرئيسية',
          style: TextStyle(
            fontFamily: 'DroidArabicKufi',
            fontWeight: FontWeight.w600,
            color: CupertinoColors.white,
            decoration: TextDecoration.none,
          ),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
        child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Timer section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TimeRemaining(),
            ),

            const SizedBox(height: 32),

            // Main BEM Card
            cardHomeWidgetDark(
              'assets/images/educ2.png',
              'مواضيع شهادة التعليم المتوسط للسنوات الماضية مع التصحيح النموذجي',
              'BEM',
              'bem',
              '',
            ),

          ],
        ),
      ),
    ),
  ),
);
}

  Widget _buildExternalCard(
      String title, String imagePath, String url, Color accentColor) {
    return InkWell(
      onTap: () => launch(url),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: accentColor.withOpacity(0.1), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Image.asset(imagePath, height: 40),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'DroidArabicKufi',
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
