import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:myEduApp/Services/averageCalculator.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import '../ad_helper/interstitialAds.dart';
import '../ad_helper/nativeAds.dart';

class secondairAverage extends StatefulWidget {
  @override
  State<secondairAverage> createState() => _secondairAverageState();
}

class _secondairAverageState extends State<secondairAverage> {
  interstitlaAds _interstitlaAds = interstitlaAds();
  final _averageCalculator = new averageCalculator();
  final firstTrim = new TextEditingController();
  final secondTrim = new TextEditingController();
  final thirdTrim = new TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false,
        onPopInvoked: (didPop) async {
          if (didPop) return;
          try {
            _interstitlaAds.interstitialAd?.show();
          } catch (ex) {
            print('ops...');
            print('something went wrong, ads faild to load ...?');
          }
          Navigator.pop(context);
        },
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'Secondair حساب معدل ',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: 'Kufi',
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
            ),
            leading: InkWell(
              onTap: () {
                try {
                  _interstitlaAds.interstitialAd?.show();
                } catch (ex) {
                  print('ops...');
                  print('something weng wrong, ads faild to load ...?');
                }
                Navigator.pop(context);
              },
              child: Icon(
                Icons.arrow_back_ios,
                color: Colors.white,
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Container(
              margin:
                  const EdgeInsets.symmetric(vertical: 0.0, horizontal: 10.0),
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        color: Color.fromARGB(255, 39, 109, 75)),
                    child: Column(
                      children: [
                        Center(
                          child: Text('Secondair معدل',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontFamily: 'Kufi',
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)),
                        ),
                        Center(
                          child: Text(
                              'هو المعدل الأدنى الذي يجب أن تتحصل عليه في شهادة التعليم المتوسط لضمان الإنتقال إلى السنة أولى ثانوي',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontFamily: 'Kufi',
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold)),
                        ),
                        Center(
                          child: Text(
                              '(كلما كان هذا المعدل أقل من 10 فهذا جيد لك) ',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontFamily: 'Kufi',
                                  color: Colors.orange,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold)),
                        ),
                        SizedBox(height: 10)
                      ],
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height / 15),
                  Table(
                    border: TableBorder(
                        horizontalInside: BorderSide(
                            width: 1,
                            color: Colors.green,
                            style: BorderStyle.solid)),
                    columnWidths: const <int, TableColumnWidth>{
                      0: FlexColumnWidth(),
                      1: FlexColumnWidth(),
                    },
                    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                    children: <TableRow>[
                      TableRow(children: <Widget>[
                        Container(
                          color: Colors.green,
                          width: MediaQuery.of(context).size.width / 3,
                          height: MediaQuery.of(context).size.height / 25,
                          child: Text('الفصل الدراسي',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontFamily: 'Kufi',
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                        ),
                        Container(
                          color: Colors.green,
                          width: MediaQuery.of(context).size.width / 3,
                          height: MediaQuery.of(context).size.height / 25,
                          child: Text('المعدل',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontFamily: 'Kufi',
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                        )
                      ])
                    ],
                  ),
                  Form(
                    child: Column(
                      children: [
                        Table(
                          columnWidths: const <int, TableColumnWidth>{
                            0: FlexColumnWidth(),
                            1: FlexColumnWidth(),
                          },
                          defaultVerticalAlignment:
                              TableCellVerticalAlignment.middle,
                          children: <TableRow>[
                            TableRow(children: <Widget>[
                              Text('الفصل الأول',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontFamily: 'Kufi',
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold)),
                              TextFormField(
                                keyboardType: TextInputType.numberWithOptions(
                                    decimal: true),
                                inputFormatters: [
                                  CustomRangeTextInputFormatter(),
                                ],
                                controller: firstTrim,
                                textAlign: TextAlign.center,
                                cursorColor: Colors.green,
                                decoration: InputDecoration(
                                  hintText: '... /20',
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(color: Colors.green),
                                  ),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.orange),
                                  ),
                                  border: UnderlineInputBorder(),
                                ),
                              )
                            ]),
                            TableRow(children: <Widget>[
                              Text('الفصل الثاني',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontFamily: 'Kufi',
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold)),
                              TextFormField(
                                keyboardType: TextInputType.numberWithOptions(
                                    decimal: true),
                                inputFormatters: [
                                  CustomRangeTextInputFormatter(),
                                ],
                                controller: secondTrim,
                                textAlign: TextAlign.center,
                                cursorColor: Colors.green,
                                decoration: InputDecoration(
                                  hintText: '... /20',
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(color: Colors.green),
                                  ),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.orange),
                                  ),
                                  border: UnderlineInputBorder(),
                                ),
                              )
                            ]),
                            TableRow(children: <Widget>[
                              Text('الفصل الثالث',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontFamily: 'Kufi',
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold)),
                              TextFormField(
                                keyboardType: TextInputType.numberWithOptions(
                                    decimal: true),
                                inputFormatters: [
                                  CustomRangeTextInputFormatter(),
                                ],
                                controller: thirdTrim,
                                textAlign: TextAlign.center,
                                cursorColor: Colors.green,
                                decoration: InputDecoration(
                                  hintText: '... /20',
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(color: Colors.green),
                                  ),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.orange),
                                  ),
                                  border: UnderlineInputBorder(),
                                ),
                              )
                            ])
                          ],
                        ),
                        SizedBox(
                            height: MediaQuery.of(context).size.height / 35),
                        Container(
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                            color: Colors.green,
                            width: 1.0,
                          ))),
                          width: MediaQuery.of(context).size.width / 8,
                          height: MediaQuery.of(context).size.height / 20,
                          child: InkWell(
                            onTap: () {
                              String _firstTrim = firstTrim.text.toString();
                              double _firstTrim_ =
                                  double.tryParse(_firstTrim) ?? 0.0;

                              String _secondTrim = secondTrim.text.toString();

                              double _secondTrim_ =
                                  double.tryParse(_secondTrim) ?? 0.0;

                              String _thirdTrim = thirdTrim.text.toString();
                              double _thirdTrim_ =
                                  double.tryParse(_thirdTrim) ?? 0.0;

                              List<double> secondairAvergae = [];
                              try {
                                secondairAvergae =
                                    _averageCalculator.secondairAverage(
                                  _firstTrim_,
                                  _secondTrim_,
                                  _thirdTrim_,
                                );
                              } catch (e) {
                                QuickAlert.show(
                                    customAsset:
                                        'assets/images/error_message.png',
                                    context: context,
                                    type: QuickAlertType.error,
                                    titleColor: Colors.red,
                                    text:
                                        'جميع المعدلات يجب أن تكون بين  0 و  20 - \n تأكد من إدخال معدلات الفصول الثلاثة -',
                                    confirmBtnText: 'OK',
                                    backgroundColor: Colors.white60,
                                    confirmBtnColor:
                                        Color.fromARGB(255, 242, 19, 3));
                              }

                              if (secondairAvergae.isNotEmpty) {
                                secondairAvergae.elementAt(0) >= 10
                                    ? QuickAlert.show(
                                        context: context,
                                        type: QuickAlertType.success,
                                        textColor:
                                            Color.fromARGB(255, 2, 130, 7),
                                        title: 'المعدل السنوي ',
                                        text: secondairAvergae
                                                .elementAt(0)
                                                .toStringAsFixed(2) +
                                            '\n' +
                                            '---------------------------'
                                                '\n يكفي أن تتحصل على معدل ' +
                                            secondairAvergae
                                                .elementAt(1)
                                                .toStringAsFixed(2) +
                                            ' في شهادة التعليم المتوسط لتضمن النجاح الى السنة أولى ثانوي ',
                                        confirmBtnText: 'OK',
                                        backgroundColor: Colors.white60,
                                        confirmBtnColor:
                                            Color.fromARGB(255, 2, 130, 7))
                                    : QuickAlert.show(
                                        customAsset:
                                            'assets/images/error_message.png',
                                        context: context,
                                        type: QuickAlertType.error,
                                        title: 'المعدل السنوي ',
                                        textColor: Colors.red,
                                        text: secondairAvergae
                                                .elementAt(0)
                                                .toStringAsFixed(2) +
                                            '\n' +
                                            '---------------------------'
                                                '\n' +
                                            'معدلك العام أقل من 10  يكفي أن تتحصل على معدل 10/20 في شهادة التعليم المتوسط لتضمن النجاح الى السنة أولى ثانوي ',
                                        confirmBtnText: 'OK',
                                        backgroundColor: Colors.white60,
                                        confirmBtnColor:
                                            Color.fromARGB(255, 250, 4, 4));

                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    content: Container(
                                      height:
                                          MediaQuery.of(context).size.height /
                                              3,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Center(child: Text('')),
                                          secondairAvergae.elementAt(0) >= 10
                                              ? Center(
                                                  child: Column(children: [
                                                    Text(
                                                        secondairAvergae
                                                                .elementAt(0)
                                                                .toStringAsFixed(
                                                                    2) +
                                                            ' المعدل السنوي ',
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.02,
                                                          color: Colors.orange,
                                                          fontFamily: 'Kufi',
                                                        )),
                                                    Text(
                                                        'يكفي أن تتحصل على معدل ' +
                                                            secondairAvergae
                                                                .elementAt(1)
                                                                .toStringAsFixed(
                                                                    2) +
                                                            ' في شهادة التعليم المتوسط لتضمن النجاح الى السنة أولى ثانوي ',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.012,
                                                          color: Colors.green,
                                                          fontFamily: 'Kufi',
                                                        ))
                                                  ]),
                                                )
                                              : Center(
                                                  child: Column(children: [
                                                    Text(
                                                        secondairAvergae
                                                                .elementAt(0)
                                                                .toStringAsFixed(
                                                                    2) +
                                                            '  المعدل السنوي  ',
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.02,
                                                          color: Colors.orange,
                                                          fontFamily: 'Kufi',
                                                        )),
                                                    Text(
                                                        'معدلك العام أقل من 10  يكفي أن تتحصل على معدل 10/20 في شهادة التعليم المتوسط لتضمن النجاح الى السنة أولى ثانوي ',
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.012,
                                                          color: Colors.green,
                                                          fontFamily: 'Kufi',
                                                        ))
                                                  ]),
                                                ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }
                            },
                            child: Ink(
                              child: Container(
                                width: MediaQuery.of(context).size.width * 0.15,
                                height:
                                    MediaQuery.of(context).size.height * 0.15,
                                alignment: Alignment.center,
                                child: Text(
                                  'OK   ',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Colors.green,
                                      fontSize:
                                          MediaQuery.of(context).size.width *
                                              0.05,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Kufi'),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        new nativeAds(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}

class CustomRangeTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text == '')
      return TextEditingValue();
    else if (double.parse(newValue.text) < 0)
      return TextEditingValue().copyWith(text: '0');

    return double.parse(newValue.text) > 20
        ? TextEditingValue().copyWith(text: '0')
        : newValue;
  }
}
