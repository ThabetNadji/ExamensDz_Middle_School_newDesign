import 'package:flutter/material.dart';

class CustomAlertDialog extends StatelessWidget {
  final Color bgColor;
  final String title;
  final String message;
  final String? positiveBtnText;
  final String? negativeBtnText;
  final Function? onPostivePressed;
  final Function? onNegativePressed;
  final double circularBorderRadius;

  CustomAlertDialog({
    required this.title,
    required this.message,
    this.circularBorderRadius = 30.0,
    this.bgColor = Colors.black87,
    this.positiveBtnText,
    this.negativeBtnText,
    this.onPostivePressed,
    this.onNegativePressed,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(message),
      backgroundColor: bgColor,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(circularBorderRadius)),
      actions: <Widget>[
        if (negativeBtnText != null)
          TextButton(
            child: Text(negativeBtnText!),
            onPressed: () {
              Navigator.of(context).pop();
              onNegativePressed?.call();
            },
          ),
        if (positiveBtnText != null)
          TextButton(
            child: Text(positiveBtnText!),
            onPressed: () {
              onPostivePressed?.call();
              Navigator.of(context, rootNavigator: true).pop();
            },
          ),
      ],
    );
  }
}
