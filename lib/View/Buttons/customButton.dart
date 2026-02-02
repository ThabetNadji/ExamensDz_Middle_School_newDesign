import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myEduApp/View/CourseProcessing/showCourses.dart';
import 'package:myEduApp/View/EndEduc/showCoursesEnd.dart';

// ignore: must_be_immutable
class CustomBTN extends StatelessWidget {
  final String courseName, years, level, sp, yearX;
  final IconData icon;

  CustomBTN(
      this.courseName, this.icon, this.years, this.level, this.sp, this.yearX);

  // ignore: unused_element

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

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      width: 140,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          padding: const EdgeInsets.symmetric(horizontal: 12),
        ),
        onPressed: () {
          if (yearX == '' && years == 'bem') {
            _showAlert2(context);
          } else {
            if (years == 'bem') {
              Navigator.push(
                context,
                CupertinoPageRoute(
                  builder: (BuildContext context) =>
                      showCoursesEnd(courseName, years, sp, yearX),
                ),
              );
            } else {
              Navigator.push(
                context,
                CupertinoPageRoute(
                  builder: (BuildContext context) =>
                      ShowCourses(courseName, years, level, sp),
                ),
              );
            }
          }
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                courseName,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'DroidArabicKufi',
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
