import 'package:flutter/material.dart';
import '../PDFreader/Viewpdf.dart';

// ignore: must_be_immutable
class CourseContentButtonMore extends StatelessWidget {
  final Viewpdf viewpdf;
  final String titleBtn;

  CourseContentButtonMore(this.viewpdf, this.titleBtn);

  @override
  Widget build(BuildContext context) {
    String link = '';
    try {
      link = titleBtn.split("/")[4];
      link = link.substring(0, link.indexOf('.pdf'));
    } catch (e) {
      print(e);
    }

    return Column(children: [
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green[900],
          foregroundColor: const Color(0xFF63d471),
        ),
        onPressed: () {
          /*try {
            _interstitlaAds.interstitialAd.show();
          } catch (ex) {
            print('ads failed to load ...');
          }*/
          Navigator.push(context,
              MaterialPageRoute(builder: (BuildContext context) => viewpdf));
        },
        child: Ink(
          child: Container(
            width: MediaQuery.of(context).size.height * 0.25,
            height: MediaQuery.of(context).size.height * 0.08,
            alignment: Alignment.center,
            child: Text(
              link,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Kufi',
                color: Colors.white,
                fontSize: MediaQuery.of(context).size.height * 0.015,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
      SizedBox(
        height: 15,
      ),
    ]);
  }
}
