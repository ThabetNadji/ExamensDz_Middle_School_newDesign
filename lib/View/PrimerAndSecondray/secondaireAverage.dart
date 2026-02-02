import 'package:flutter/material.dart';

class secondaireAverage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _secondaireAverage();
}

class _secondaireAverage extends State<secondaireAverage> {
  @override
  void initState() {
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(' BEM  حساب معدل   ',
            textAlign: TextAlign.center,
            style: TextStyle(
                color: Colors.white,
                fontFamily: 'DroidArabicKufi',
                fontSize: 15,
                fontWeight: FontWeight.bold)),
      ),
      body: Container(
          child: Center(
        child: Text('moyenne calculation'),
      )),
    );
  }
}
