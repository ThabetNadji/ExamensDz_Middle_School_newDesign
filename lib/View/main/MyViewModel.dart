import 'dart:io';
import 'package:http/http.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
//import 'package:flutter_styled_toast/flutter_styled_toast.dart';

import 'ModernNotification.dart';

class MyViewModel extends ChangeNotifier {
  File? fileX;
  File? getfileX() => fileX; // get from file

  String? pubUrl;
  bool stateDownload = false;
  bool getDownloadState() => stateDownload;
  setDownloadState(bool x) => stateDownload = x;

  // ThemViewer
  bool themView = false;
  bool getThemeView() => themView;
  setThemView(bool b) {
    themView = b;
    //setDownloadState(true);
    //notifyListeners();
  }

  bool isExpanded = false;
  getIsExpanded() {
    return isExpanded;
  }

  setExpanded(bool isEx) {
    isExpanded = isEx;
    notifyListeners();
  }

  String _filePath = '';
  String getFilePath() => _filePath; // get from path

  List<int>? fileList;
  List<int>? getList() => fileList;

  double _pro = 0;
  double _progress = 0; // initiale value
  int getDownloadProgress() => _progress.toInt(); // get update
  int getPro() => _pro.toInt();
  setDownloadProgress(double x) => _progress = x;

  void startDownloading(String url) async {
    // Reset state to avoid showing previous file
    _progress = 0;
    stateDownload = false;
    fileX = null;
    notifyListeners();
    
    // update
    pubUrl = url;
    print('Starting Downloading  ----------------------->');
    print('url= ' + url);
    final request = Request('GET', Uri.parse(url));
    final StreamedResponse response = await Client().send(request);
    final contentLength = response.contentLength ?? 0;

    List<int> bytes = [];

    response.stream.listen(
      (List<int> newBytes) {
        bytes.addAll(newBytes);
        final downloadedLength = bytes.length;
        _progress = contentLength > 0 ? (downloadedLength / contentLength) * 100 : 0;
        notifyListeners();
      },
      onDone: () async {
        String filename = 'myDownload.pdf';
        final _externalDirectory = await getExternalStorageDirectory();
        if (_externalDirectory != null) {
          var dir = Directory("${_externalDirectory.path}/$filename");
          final file = File(dir.path); // file with directory
          fileX = await file.writeAsBytes(bytes,
              flush: true); // write the pdf in the directory
          stateDownload = true;

          String link;
          print(url);
          link = url.split("/")[7];

          link = link.replaceAll("2_Secondary", "");
          link = link.replaceAll("%2F1", "");
          link = link.replaceAll("%2F1", "");
          link = link.replaceAll("%2Farab", "");
          link = link.replaceAll("%2Fxmore", "");
          link = link.replaceAll("%2F", ""); //%20
          link = link.replaceAll("%20", ""); //%20
          link = link.substring(0, link.indexOf('.pdf'));
          //link = link.replaceAll("%40", "@");
          link = link.replaceAll("2_Secondary%2F1%2Farab%2Fxmore%2F", " ");
          //print('->>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>-');
          //print(link);
          //fileList = bytes;
          notifyListeners();
        }
      },
      onError: (e) {
        print(e);
      },
      cancelOnError: true,
    );
  }

  savingFile(String newPath, String fileName, BuildContext context) async {
    print('____________________________________copy file )');
    print('newPath' + newPath);
    print('fileName' + (pubUrl?.split("/")[5] ?? ''));
    final _externalDirectory = await getExternalStorageDirectory();
    if (_externalDirectory != null && fileX != null) {
      var _dir = Directory("${_externalDirectory.path}/$newPath");
      if (_dir.existsSync()) {
        print('dir existe');
        fileX!.copy(_dir.path + '/' + fileName);
      } else {
        print('dir dont existe ...');
        var directory = await Directory(_externalDirectory.path + '/' + newPath)
            .create(recursive: true);
        fileX!.copy(directory.path + '/' + fileName);
        print('a new one is created successfully ...');
      }
    }
    print('saving proccess end ...');
    ModernNotification.show(
      context,
      title: 'تم حفظ الملف',
      message: 'يمكنك الآن تصفح الملف بدون الحاجة للإتصال بالإنترنت',
      type: NotificationType.success,
    );
  }

  savingFileBEM(BuildContext context, String newPath, String fileName) {
    ModernNotification.show(
      context,
      title: 'نعتذر',
      message: 'خاصية حفظ ملفات شهادة التعليم المتوسط غير متوفره الآن، سيتم إضافتها في الإصدارات القادمة',
      type: NotificationType.error,
    );
  }

  deletFile() async {
    if (getDownloadProgress() == 100 && fileX != null) {
      fileX!.delete();
      //print('file deleted ...');
    } else {
      //print('cant delete the file ...');
    }
  }
}
