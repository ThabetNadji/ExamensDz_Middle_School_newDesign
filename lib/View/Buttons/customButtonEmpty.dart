import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomButtonEmpty extends StatelessWidget {
  final String courseName;
  final IconData icon;
  final String years;

  CustomButtonEmpty(this.courseName, this.icon, this.years);

  // ignore: unused_element
  void _showAlert(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              content: Text("useless button ... "),
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      width: 140,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey[300],
          foregroundColor: Colors.grey[700],
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          padding: const EdgeInsets.symmetric(horizontal: 12),
        ),
        onPressed: () {
          _showAlert(context);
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
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
