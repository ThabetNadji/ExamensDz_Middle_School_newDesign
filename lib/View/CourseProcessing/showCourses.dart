import 'package:flutter/material.dart';
import 'package:myEduApp/View/CourseProcessing/readerTheme.dart';
import 'package:myEduApp/View/main/NetworkCheck.dart';
import 'package:myEduApp/View/main/devicesType.dart';
import 'package:myEduApp/View/main/theme.dart';
import 'package:provider/provider.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';

import '../ad_helper/nativeAds.dart';
import 'curvedPainter_.dart';
import 'getCourses.dart';

// ignore: must_be_immutable
class ShowCourses extends StatefulWidget {
  String years, courseName, level, sp;

  ShowCourses(this.courseName, this.years, this.level, this.sp);
  @override
  _ShowCoursesState createState() => _ShowCoursesState();
}

class _ShowCoursesState extends State<ShowCourses>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<GetCourses> getCoursesList = [];

  late BuildContext backContext;

  @override
  void initState() {
    /*
    BackButtonInterceptor.add(myInterceptor);
    print('--------------------------------------');
    print('showCourses context is ');
    print(context);
    print('--------------------------------------');
    */
    _tabController = TabController(length: 4, vsync: this);
    super.initState();
  }

  // ignore: unused_element
  void _showAlert(BuildContext context) {
    QuickAlert.show(
        context: context,
        type: QuickAlertType.success,
        customAsset: 'assets/images/book.jpg',
        //titleColor: Colors.red,
        textColor: Color.fromARGB(255, 2, 130, 7),
        title: 'إعدادات قارئ الملفات ',
        confirmBtnText: 'OK',
        backgroundColor: Colors.white60,
        confirmBtnColor: Color.fromARGB(255, 2, 130, 7),
        widget: readerTheme());
  }

  @override
  Widget build(BuildContext context) {
    backContext = context;
    NetworkCheck networkChecker = new NetworkCheck();

    devicesType _devicesType = new devicesType();
    String devType = _devicesType.getDeviceType(context);
    return Consumer<ThemeProvider>(builder: (context, value, child) {
      return new MaterialApp(
          theme: value.getTheme(),
          home: Scaffold(
            appBar: AppBar(
              actions: <Widget>[
                Padding(
                    padding: EdgeInsets.only(right: 5.0),
                    child: GestureDetector(
                      onTap: () {
                        _showAlert(context);
                      },
                      child: Icon(
                        Icons
                            .miscellaneous_services_sharp, //blur_on_outlined  import_contacts
                        size: 26.0,
                      ),
                    )),
              ],
              leading: InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back_ios, color: Colors.white),
              ),
              title: Text(
                widget.courseName + ' ' + widget.years + ' ' + widget.sp,
                style: TextStyle(
                    fontFamily: 'Kufi',
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
              ),
              flexibleSpace: Container(
                decoration: value.getTheme() == ThemeData.light().copyWith()
                    ? BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              const Color(0xFF167F57),
                              const Color(0xFF167F77),
                              const Color(0xFF167F82),
                              const Color(0xFF167F99)
                              //add more colors for gradient
                            ],
                            begin:
                                Alignment.topLeft, //begin of the gradient color
                            end: Alignment.topRight, //end of the gradient color
                            stops: [0, 0.2, 0.7, 0.8]),

                        borderRadius:
                            BorderRadius.circular(0), //border corner radius
                      )
                    : BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              const Color(0x00000000),
                              const Color(0x00000000),
                              const Color(0x00000000),
                              const Color(0x00000000)
                              //add more colors for gradient
                            ],
                            begin:
                                Alignment.topLeft, //begin of the gradient color
                            end: Alignment.topRight, //end of the gradient color
                            stops: [0, 0.2, 0.7, 0.8]),

                        borderRadius:
                            BorderRadius.circular(0), //border corner radius
                      ),
              ), // green
              bottom: TabBar(
                unselectedLabelColor: Colors.white,
                labelColor: Colors.orange,
                tabs: [
                  Tab(
                    child: Text(
                      "فصل 1",
                      style: TextStyle(
                        fontFamily: 'Kufi',
                        fontSize: MediaQuery.of(context).size.height * 0.017,
                      ),
                    ),
                  ),
                  Tab(
                    child: Text(
                      "2 فصل",
                      style: TextStyle(
                        fontFamily: 'Kufi',
                        fontSize: MediaQuery.of(context).size.height * 0.017,
                      ),
                    ),
                  ),
                  Tab(
                    child: Text("3 فصل",
                        style: TextStyle(
                          fontFamily: 'Kufi',
                          fontSize: MediaQuery.of(context).size.height * 0.017,
                        )),
                  ),
                  Tab(
                    child: Text("مرفقات",
                        style: TextStyle(
                          fontFamily: 'Kufi',
                          fontSize: MediaQuery.of(context).size.height * 0.017,
                        )),
                  )
                ],
                indicatorColor: Colors.orange,
                indicatorSize: TabBarIndicatorSize.tab,
                controller: _tabController,
              ),
              bottomOpacity: 1,
            ),
            body: TabBarView(
              children: <Widget>[
                SingleChildScrollView(
                    child: Column(children: [
                  Center(
                      child: Column(
                    children: [
                      Text(''),
                      devType == 'isPhone'
                          ? Text(
                              'قائمة الفروض و الإختبارات',
                              style: TextStyle(
                                fontFamily: 'Kufi',
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.05,
                              ),
                            )
                          : Text(
                              'قائمة الفروض و الإختبارات',
                              style: TextStyle(
                                fontFamily: 'Kufi',
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.015,
                              ),
                            ),
                      SizedBox(
                        height: 20,
                      ),
                      FutureBuilder(
                        future: networkChecker.isInternet(),
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            if (snapshot.data.toString() == 'true') {
                              // its mean that is a good inernet connection
                              return Center(
                                  child: Column(
                                children: [
                                  devType == 'isPhone'
                                      ? Text(
                                          'إذا قمت بحفظ ملفات في هذا القسم ،فعليك أن تقوم بإيقاف إتصالك بالأنترنت لتظهر لك المواضيع المحملة',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontFamily: 'Kufi',
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.022,
                                              color: Colors.green),
                                        )
                                      : Text(
                                          'إذا قمت بحفظ ملفات في هذا القسم ،فعليك أن تقوم بإيقاف إتصالك بالأنترنت لتظهر لك المواضيع المحملة',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontFamily: 'Kufi',
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.01,
                                              color: Colors.green),
                                        ),
                                  curvedPainter_(),
                                ],
                              ));
                            } else {
                              // no iternet connection
                              return Text(
                                '',
                                style: TextStyle(
                                    fontFamily: 'Kufi',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 8,
                                    color: Colors.orange),
                              );
                            }
                          } else {
                            // something went wrong
                            return Text(
                              '',
                              style: TextStyle(
                                  fontFamily: 'Kufi',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 8,
                                  color: Colors.orange),
                            );
                          }
                        },
                      ),
                      GetCourses(widget.courseName, widget.years, 'first_trim',
                          widget.level, widget.sp, ''),
                      SizedBox(
                        height: 20,
                      ),
                      new nativeAds(),
                    ],
                  ))
                ])),
                SingleChildScrollView(
                    child: Column(children: [
                  Center(
                      child: Column(
                    children: [
                      Text(''),
                      devType == 'isPhone'
                          ? Text(
                              'قائمة الفروض و الإختبارات',
                              style: TextStyle(
                                fontFamily: 'Kufi',
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.05,
                              ),
                            )
                          : Text(
                              'قائمة الفروض و الإختبارات',
                              style: TextStyle(
                                fontFamily: 'Kufi',
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.015,
                              ),
                            ),
                      SizedBox(
                        height: 20,
                      ),
                      FutureBuilder(
                        future: networkChecker.isInternet(),
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            if (snapshot.data.toString() == 'true') {
                              // its mean that is a good inernet connection
                              return Center(
                                  child: Column(
                                children: [
                                  devType == 'isPhone'
                                      ? Text(
                                          'إذا قمت بحفظ ملفات في هذا القسم ،فعليك أن تقوم بإيقاف إتصالك بالأنترنت لتظهر لك المواضيع المحملة',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontFamily: 'Kufi',
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.022,
                                              color: Colors.green),
                                        )
                                      : Text(
                                          'إذا قمت بحفظ ملفات في هذا القسم ،فعليك أن تقوم بإيقاف إتصالك بالأنترنت لتظهر لك المواضيع المحملة',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontFamily: 'Kufi',
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.01,
                                              color: Colors.green),
                                        ),
                                  curvedPainter_(),
                                ],
                              ));
                            } else {
                              // no iternet connection
                              return Text(
                                '',
                                style: TextStyle(
                                    fontFamily: 'Kufi',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 8,
                                    color: Colors.orange),
                              );
                            }
                          } else {
                            // something went wrong
                            return Text(
                              '',
                              style: TextStyle(
                                  fontFamily: 'Kufi',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 8,
                                  color: Colors.orange),
                            );
                          }
                        },
                      ),
                      GetCourses(widget.courseName, widget.years, 'second_trim',
                          widget.level, widget.sp, ''),
                      SizedBox(
                        height: 20,
                      ),
                      new nativeAds(),
                    ],
                  ))
                ])),
                SingleChildScrollView(
                    child: Column(children: [
                  Center(
                      child: Column(
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      devType == 'isPhone'
                          ? Text(
                              'قائمة الفروض و الإختبارات',
                              style: TextStyle(
                                fontFamily: 'Kufi',
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.05,
                              ),
                            )
                          : Text(
                              'قائمة الفروض و الإختبارات',
                              style: TextStyle(
                                fontFamily: 'Kufi',
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.015,
                              ),
                            ),
                      SizedBox(
                        height: 20,
                      ),
                      FutureBuilder(
                        future: networkChecker.isInternet(),
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            if (snapshot.data.toString() == 'true') {
                              // its mean that is a good inernet connection
                              return Center(
                                  child: Column(
                                children: [
                                  devType == 'isPhone'
                                      ? Text(
                                          'إذا قمت بحفظ ملفات في هذا القسم ،فعليك أن تقوم بإيقاف إتصالك بالأنترنت لتظهر لك المواضيع المحملة',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontFamily: 'Kufi',
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.022,
                                              color: Colors.green),
                                        )
                                      : Text(
                                          'إذا قمت بحفظ ملفات في هذا القسم ،فعليك أن تقوم بإيقاف إتصالك بالأنترنت لتظهر لك المواضيع المحملة',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontFamily: 'Kufi',
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.01,
                                              color: Colors.green),
                                        ),
                                  curvedPainter_(),
                                ],
                              ));
                            } else {
                              // no iternet connection
                              return Text(
                                '',
                                style: TextStyle(
                                    fontFamily: 'Kufi',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 8,
                                    color: Colors.orange),
                              );
                            }
                          } else {
                            // something went wrong
                            return Text(
                              '',
                              style: TextStyle(
                                  fontFamily: 'Kufi',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 8,
                                  color: Colors.orange),
                            );
                          }
                        },
                      ),
                      GetCourses(widget.courseName, widget.years, 'third_trim',
                          widget.level, widget.sp, ''),
                      SizedBox(
                        height: 20,
                      ),
                      new nativeAds(),
                    ],
                  ))
                ])),
                SingleChildScrollView(
                    child: Column(children: [
                  Center(
                      child: Column(
                    children: [
                      Text(''),
                      devType == 'isPhone'
                          ? Text(
                              ' مراجع و ملخصات و ملفات اضافية متنوعة  ',
                              style: TextStyle(
                                fontFamily: 'Kufi',
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.05,
                              ),
                            )
                          : Text(
                              ' مراجع و ملخصات و ملفات اضافية متنوعة  ',
                              style: TextStyle(
                                fontFamily: 'Kufi',
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.015,
                              ),
                            ),
                      SizedBox(
                        height: 20,
                      ),
                      FutureBuilder(
                        future: networkChecker.isInternet(),
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            if (snapshot.data.toString() == 'true') {
                              // its mean that is a good inernet connection
                              return Center(
                                  child: Column(
                                children: [
                                  devType == 'isPhone'
                                      ? Text(
                                          'إذا قمت بحفظ ملفات في هذا القسم ،فعليك أن تقوم بإيقاف إتصالك بالأنترنت لتظهر لك المواضيع المحملة',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontFamily: 'Kufi',
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.022,
                                              color: Colors.green),
                                        )
                                      : Text(
                                          'إذا قمت بحفظ ملفات في هذا القسم ،فعليك أن تقوم بإيقاف إتصالك بالأنترنت لتظهر لك المواضيع المحملة',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontFamily: 'Kufi',
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.01,
                                              color: Colors.green),
                                        ),
                                  curvedPainter_(),
                                ],
                              ));
                            } else {
                              // no iternet connection
                              return Text(
                                '',
                                style: TextStyle(
                                    fontFamily: 'Kufi',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 8,
                                    color: Colors.orange),
                              );
                            }
                          } else {
                            // something went wrong
                            return Text(
                              '',
                              style: TextStyle(
                                  fontFamily: 'Kufi',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 8,
                                  color: Colors.orange),
                            );
                          }
                        },
                      ),
                      Text(''),
                      SizedBox(
                        height: 20,
                      ),
                      new nativeAds(),
                      GetCourses(widget.courseName, widget.years, 'xmore',
                          widget.level, widget.sp, ''),
                    ],
                  ))
                ]))
              ],
              controller: _tabController,
            ),
          ));
    });
  }
}
