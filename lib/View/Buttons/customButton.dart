import 'package:flutter/material.dart';
import 'package:myEduApp/View/CourseProcessing/showCourses.dart';
import 'package:myEduApp/View/EndEduc/showCoursesEnd.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';

// ignore: must_be_immutable
class CustomBTN extends StatelessWidget {
  final String courseName, years, level, sp, yearX;
  final IconData icon;

  CustomBTN(
      this.courseName, this.icon, this.years, this.level, this.sp, this.yearX);

  // ignore: unused_element

  void _showAlert2(BuildContext context) {
    QuickAlert.show(
        customAsset: 'assets/images/error_message.png',
        context: context,
        type: QuickAlertType.success,
        //titleColor: Color.fromARGB(255, 0, 110, 4),
        title: 'Opps ...',
        textColor: Color.fromARGB(255, 246, 19, 3),
        text: ' قم بإختيار السنة التي تريد عرض مواضيعها ',
        confirmBtnText: 'OK',
        backgroundColor: Colors.white60,
        confirmBtnColor: Color.fromARGB(255, 246, 19, 3));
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
                MaterialPageRoute(
                  builder: (BuildContext context) =>
                      showCoursesEnd(courseName, years, sp, yearX),
                ),
              );
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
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
