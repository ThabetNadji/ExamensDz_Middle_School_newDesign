import 'package:flutter/material.dart';
import 'package:myEduApp/View/calculator/probaAverage.dart';
import '../calculator/bemAverage.dart';
import '../calculator/secondairAverage.dart';

// ignore: must_be_immutable
class horizantalListView extends StatefulWidget {
  @override
  State<horizantalListView> createState() => _horizantalListViewState();
}

class _horizantalListViewState extends State<horizantalListView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 0.0),
      height: 140,
      child: ListView(
        reverse: true,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: <Widget>[
          _buildCalcCard(
            context,
            'BEM حساب معدل',
            'assets/images/calculator3.png',
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => bemAverage()),
            ),
          ),
          _buildCalcCard(
            context,
            'حساب معدل الثانوي',
            'assets/images/management.png',
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => secondairAverage()),
            ),
          ),
          _buildCalcCard(
            context,
            'حساب النقاط اللازمة',
            'assets/images/idea.png',
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => probaAverage()),
            ),
            width: 180,
          ),
        ],
      ),
    );
  }

  Widget _buildCalcCard(
      BuildContext context, String title, String imagePath, VoidCallback onTap,
      {double width = 140}) {
    return Container(
      width: width,
      margin: const EdgeInsets.only(left: 12),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(imagePath, height: 40),
                const SizedBox(height: 12),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'DroidArabicKufi',
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  static interstitialAds2() {}
}

class interstitlaAds2 {}
