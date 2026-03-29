import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myEduApp/View/Buttons/CustomAlertDialog.dart';
import 'package:myEduApp/View/Buttons/courseContentButtonOffLign.dart';
import 'package:myEduApp/View/main/ModernNotification.dart';
import 'package:myEduApp/View/main/NetworkCheck.dart';
import 'package:path_provider/path_provider.dart';

import 'dart:ui';
import '../../Controller/GetExpan.dart';
import '../PrimerAndSecondray/AsymmetricGlassBorderPainter.dart';
import 'getCoursesWidget.dart';
import 'package:flutter/cupertino.dart';


// ignore: must_be_immutable
class GetCourses extends StatefulWidget {
  String subject = 'sub',
      years = 'y',
      tri = 'tr',
      level = 'level',
      speciality = 'sp',
      yearX = 'x';
  @override
  GetCoursesState createState() => GetCoursesState();

  //constructer

  GetCourses(String subject_, String years_, tri_, String level_,
      String speciality_, String yearX_) {
    tri = tri_;
    level = level_; // info  phy  eng ....
    yearX = yearX_;

    // subject
    if (subject_ == 'لغة عربية') {
      subject = 'arab';
    } else {
      if (subject_ == 'رياضيات') {
        subject = 'math';
      } else {
        if (subject_ == 'تربية علمية') {
          subject = 'science';
        } else {
          if (subject_ == ' إسلامية') {
            subject = 'islam';
          } else {
            if (subject_ == 'تربية مدنية') {
              subject = 'madania';
            } else {
              if (subject_ == 'إجتماعيات') {
                subject = 'geo_hes';
              } else {
                if (subject_ == 'فرنسية') {
                  subject = 'fr';
                }
                if (subject_ == 'إنجليزية') {
                  subject = 'eng';
                } else {
                  if (subject_ == 'فيزياء') {
                    subject = 'phy';
                  } else {
                    if (subject_ == 'إعلام آلي') {
                      subject = 'info';
                    }
                    if (subject_ == 'علوم الطبيعة') {
                      subject = 'science';
                    } else {
                      if (subject_ == 'فلسفة') {
                        subject = 'phelo';
                      } else {
                        if (subject_ == 'ه ميكانيكية') {
                          subject = 'mecanique';
                        } else {
                          if (subject_ == 'ه طرائق') {
                            subject = 'gen_proc';
                          } else {
                            if (subject_ == 'ه كهربائية') {
                              subject = 'elec';
                            } else {
                              if (subject_ == 'ه مدنية') {
                                subject = 'gen_civil';
                              } else {
                                if (subject_ == 'تسيير مالي') {
                                  subject = 'fen';
                                } else {
                                  if (subject_ == 'قانون') {
                                    subject = 'loi';
                                  } else {
                                    if (subject_ == 'إ و المناجمنت') {
                                      subject = 'manag';
                                    } else {
                                      if (subject_ == 'لغة إيطالية') {
                                        subject = 'italia';
                                      } else {
                                        if (subject_ == 'لغة ألمانية') {
                                          subject = 'german';
                                        } else {
                                          if (subject_ == 'لغة إسبانية') {
                                            subject = 'spag';
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }

    // level
    if (years_ == 'أولى إبتدائي' ||
        years_ == 'أولى متوسط' ||
        years_ == 'أولى ثانوي') {
      years = '1';
    } else {}
    if (years_ == 'الثانية إبتدائي' ||
        years_ == 'الثاني ة متوسط' ||
        years_ == 'ثانية ثانوي') {
      years = '2';
    } else {
      if (years_ == 'الثالثة إبتدائي' ||
          years_ == 'الثالثة متوسط' ||
          years_ == 'الثالثة ثانوي') {
        years = '3';
      } else {
        if (years_ == 'الرابعة إبتدائي' || years_ == 'الرابعة متوسط') {
          years = '4';
        } else {
          if (years_ == 'الخامسة إبتدائي') {
            years = '5';
          } else {
            if (years_ == 'CinqEme') {
              years = 'CinqEme';
            } else {
              if (years_ == 'bem') {
                years = 'bem';
              } else {
                if (years_ == 'Bac') {
                  years = 'Bac';
                }
              }
            }
          }
        }
      }
    }
  }
}

class GetCoursesState extends State<GetCourses> {
  @override
  void initState() {
    super.initState();
    Get.put(GetExpan());
    networkCheck.isInternet().then((internetState) {
      if (internetState == 'false') {
        getFiles(); //call getFiles() function on initial state.
      }
    });
  }

  NetworkCheck networkCheck = new NetworkCheck();
  // ignore: unused_field
  var _files;
  bool test0 = true;
  List<FileSystemEntity> _filesPDF = [];
  String dirX = '';
  void getFiles() async {
    String newPath = widget.level +
        '/' +
        widget.years +
        '/' +
        widget.subject +
        '/' +
        widget.tri +
        '/';
    final _externalDirectory = await getExternalStorageDirectory();
    if (_externalDirectory != null) {
      var _dir = Directory("${_externalDirectory.path}/$newPath");
      dirX = _dir.path;
      print('----------------------> path provider ....');
      print(_dir.path);
      if (_dir.existsSync()) {
        Directory dir = Directory(dirX);
        List<FileSystemEntity> _files;
        _files = dir.listSync(recursive: true, followLinks: false);
        
        List<FileSystemEntity> tempPDF = [];
        for (FileSystemEntity entity in _files) {
          String path = entity.path;
          if (path.endsWith('.pdf')) tempPDF.add(entity);
        }
        
        setState(() {
          _filesPDF = tempPDF;
        });
      } else {
        print('no files to show ....');
      }
    }
  }

  void deleteFile(int index, BuildContext context) {
    var dialog = CustomAlertDialog(
        title: "تأكيد العملية",
        message: "تريد فعلا حذف الملف ؟",
        onPostivePressed: () {
          _filesPDF[index].delete();
          ModernNotification.show(
            context,
            title: 'تم حذف الملف بنجاح',
            message: 'تمت إزالة الملف من جهازك',
            type: NotificationType.success,
          );
        },
        positiveBtnText: 'نعم',
        negativeBtnText: 'لا');
    showDialog(context: context, builder: (BuildContext context) => dialog);
  }

  @override
  Widget build(BuildContext context) {
    ScrollController sc = ScrollController();
    int i = 0;
    return FutureBuilder(
      future: networkCheck.isInternet(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          if (snapshot.data.toString() == 'true') {
            return GetCoursesWidget(
              subject: widget.subject,
              years: widget.years,
              tri: widget.tri,
              level: widget.level,
              speciality: widget.speciality,
              yearX: widget.yearX,
            );
          } else {
            return _filesPDF.isEmpty
                ? Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: Stack(
                          children: [
                            // Glass background
                            BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                              child: Container(
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).brightness == Brightness.dark 
                                    ? Colors.white.withOpacity(0.05)
                                    : Colors.black.withOpacity(0.05),
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: Theme.of(context).brightness == Brightness.dark
                                      ? Colors.white.withOpacity(0.1)
                                      : Colors.black.withOpacity(0.1),
                                    width: 1,
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.withOpacity(0.1),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.wifi_off_rounded,
                                        size: 42,
                                        color: Colors.orangeAccent,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    Text(
                                      'لا يوجد اتصال بالإنترنت',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: 'DroidArabicKufi',
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context).brightness == Brightness.dark 
                                          ? Colors.white 
                                          : Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      "تحقق من إتصال جهازك بشبكة الأنترنت\nلـم تقم بتحميل أي ملفات في هـذا القسـم",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: 'DroidArabicKufi',
                                        fontSize: 13,
                                        color: Theme.of(context).brightness == Brightness.dark 
                                          ? Colors.white.withOpacity(0.6)
                                          : Colors.black54,
                                        height: 1.6,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            // Asymmetric glass border
                            Positioned.fill(
                              child: IgnorePointer(
                                child: CustomPaint(
                                  painter: AsymmetricGlassBorderPainter(radius: 24),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                : Scrollbar(
                    thumbVisibility: true,
                    controller: sc,
                    child: ListView.builder(
                      controller: sc,
                      // scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      //if file/folder list is grabbed, then show here
                      itemCount: _filesPDF.length,
                      itemBuilder: (context, index) {
                        i = i + 1;
                        String s = _filesPDF[index].path.split('/').last;
                        String ss = s.substring(0, s.indexOf('.pdf'));
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Stack(
                              children: [
                                // Glass background
                                BackdropFilter(
                                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                                  child: Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).brightness == Brightness.dark 
                                        ? Colors.white.withOpacity(0.08)
                                        : Colors.black.withOpacity(0.05),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: Theme.of(context).brightness == Brightness.dark
                                          ? Colors.white.withOpacity(0.12)
                                          : Colors.black.withOpacity(0.1),
                                        width: 1,
                                      ),
                                    ),
                                    child: Row(
                                      textDirection: TextDirection.rtl,
                                      children: [
                                        // Delete Button
                                        Container(
                                          decoration: BoxDecoration(
                                            color: Colors.red.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: IconButton(
                                            icon: const Icon(Icons.delete_forever_outlined, color: Colors.redAccent, size: 22),
                                            onPressed: () => deleteFile(index, context),
                                            tooltip: 'حذف',
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        
                                        // Title
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                widget.tri != 'xmore' 
                                                  ? 'النموذج رقم ${i.toString()}' 
                                                  : ss,
                                                style: TextStyle(
                                                  fontFamily: 'DroidArabicKufi',
                                                  fontWeight: FontWeight.bold,
                                                  color: Theme.of(context).brightness == Brightness.dark 
                                                    ? Colors.white 
                                                    : Colors.black87,
                                                  fontSize: 15,
                                                ),
                                              ),
                                              if (widget.tri != 'xmore')
                                                Text(
                                                  ss,
                                                  style: TextStyle(
                                                    fontFamily: 'DroidArabicKufi',
                                                    color: Theme.of(context).brightness == Brightness.dark 
                                                      ? Colors.white.withOpacity(0.5)
                                                      : Colors.black54,
                                                    fontSize: 10,
                                                  ),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        
                                        // Open Button
                                        courseContentButtonOffLign(
                                          null,
                                          _filesPDF[index].path.toString(),
                                          ' النموذج رقم ' + i.toString(),
                                          widget.tri,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                // Asymmetric glass border
                                Positioned.fill(
                                  child: IgnorePointer(
                                    child: CustomPaint(
                                      painter: AsymmetricGlassBorderPainter(radius: 20),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
          }
        } else {
          //SizedBox( height: 100,),
          return Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    const SizedBox(height: 35),
    
    // Modern circular progress with gradient
    Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            Colors.orange.withOpacity(0.1),
            Colors.orange.withOpacity(0.05),
          ],
        ),
      ),
      child: const CupertinoActivityIndicator(
        radius: 20,
        color: Colors.orange,
      ),
    ),
    
    const SizedBox(height: 20),
    
    const Text(
      '',
      style: TextStyle(
        fontFamily: 'Kufi',
        color: Colors.orange,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  ],
);
        } //plagiarism_outlined
      },
    );
  }
}
