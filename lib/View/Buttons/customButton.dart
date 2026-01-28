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
        margin: EdgeInsets.all(8),
        width: 130,
        height: 45,
        // ignore: deprecated_member_use
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green[900],
            foregroundColor: const Color(0xFF63d471),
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
                            showCoursesEnd(courseName, years, sp, yearX)));
              } else {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (BuildContext context) =>
                            ShowCourses(courseName, years, level, sp)));
              }
            }
          },
          label: Text(
            courseName,
            style: TextStyle(
                color: Colors.white,
                fontFamily: 'Kufi',
                fontSize: 10,
                fontWeight: FontWeight.bold),
          ),
          icon: Icon(
            icon,
            color: Colors.white,
          ),
        ));
  }
}
