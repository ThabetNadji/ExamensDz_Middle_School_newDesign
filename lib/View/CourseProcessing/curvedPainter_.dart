import 'package:flutter/cupertino.dart';
import '../main/CurvePainter.dart';

class curvedPainter_ extends StatelessWidget {
  const curvedPainter_({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 10,
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width / 1.1,
          height: 5, //Use of SizedBox
          child: CustomPaint(
            painter: CurvePainter(),
          ),
        ),
        SizedBox(
          height: 10,
        ),
      ],
    );
  }
}
