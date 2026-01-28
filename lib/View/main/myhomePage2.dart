import 'package:flutter/material.dart';
import 'package:myEduApp/View/main/timeRemaing.dart';
import 'package:url_launcher/url_launcher.dart';
import '../PrimerAndSecondray/horizantalListView.dart';
import 'CurvePainter.dart';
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
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 10, //Use of SizedBox
            ),
            timeRemaing(),
            SizedBox(
              height: 10, //Use of SizedBox
            ),
            Column(
              //crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 5, //Use of SizedBox
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width / 1.25,
                  height: 5, //Use of SizedBox
                  child: CustomPaint(
                    size: const Size(200, 3),
                    painter: CurvePainter(),
                  ),
                ),
                /*Text(' حساب المعدلات ',
                    textAlign: TextAlign.end,
                    style: TextStyle(
                        fontFamily: 'Kufi',
                        fontSize: 15,
                        fontWeight: FontWeight.bold)),*/
                Container(
                  height: 120,
                  child: ListView(
                      physics: NeverScrollableScrollPhysics(),
                      children: [horizantalListView()]),
                ),
              ],
            ),
            Center(
              child: Column(
                children: <Widget>[
                  SizedBox(
                    height: 15, //Use of SizedBox
                  ),
                  Container(
                    child: Column(
                      children: <Widget>[
                        SizedBox(
                          height: 2,
                        ),
                        Container(
                          child: Column(
                            children: <Widget>[
                              cardHomeWidgetDark(
                                  'assets/images/educ2.png',
                                  ' مواضيع شهادة التعليم المتوسط لسنوات الماضيه مع التصحيح النموذجي ',
                                  'Bem',
                                  'bem',
                                  ''),
                            ],
                          ),
                        ),
                        //nativeAds(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height / 24, //Use of SizedBox
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width / 1.25,
              height: 5, //Use of SizedBox
              child: CustomPaint(
                size: const Size(200, 3),
                painter: CurvePainter(),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height / 24, //Use of SizedBox
            ),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Column(
                children: [
                  InkWell(
                      child: Text('قيمنا على منتجر التطبيقات',
                          style: TextStyle(
                              fontFamily: 'Kufi',
                              fontSize: MediaQuery.of(context).size.width / 35,
                              fontWeight: FontWeight.bold)),
                      onTap: () => launch(
                          'https://play.google.com/store/apps/details?id=com.Moyenne.ExamensDZ')),
                  Image(
                    image: const AssetImage('assets/images/rating.png'),
                    height: MediaQuery.of(context).size.height / 7,
                    width: MediaQuery.of(context).size.width / 2,
                  ),
                ],
              ),
              Column(
                children: [
                  InkWell(
                      child: Text('إكتشف المزيد من تطبيقاتنا',
                          style: TextStyle(
                              fontFamily: 'Kufi',
                              fontSize: MediaQuery.of(context).size.width / 35,
                              fontWeight: FontWeight.bold)),
                      onTap: () => launch(
                          'https://play.google.com/store/apps/dev?id=5349427085100767597&pli=1')),
                  Image(
                    image:
                        const AssetImage('assets/images/google-play-badge.png'),
                    height: MediaQuery.of(context).size.height / 7,
                    width: MediaQuery.of(context).size.width / 2.5,
                  ),
                ],
              )
            ]),
            SizedBox(
              width: MediaQuery.of(context).size.width / 1.25,
              height: 5, //Use of SizedBox
              child: CustomPaint(
                size: const Size(200, 3),
                painter: CurvePainter(),
              ),
            ),
            Center(
                child: Text('$now  ExamensDZ  جميع الحقوق محفوظة    ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontFamily: 'Kufi',
                        fontSize: MediaQuery.of(context).size.height * 0.012,
                        fontWeight: FontWeight.bold)))
          ],
        ),
      ),
    );
  }
}
