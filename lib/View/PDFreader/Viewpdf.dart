import 'dart:math';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/percent_indicator.dart';

import 'package:myEduApp/View/PDFreader/quotation.dart';
import 'package:myEduApp/View/main/MyViewModel.dart';
import 'package:myEduApp/View/PDFreader/PdfView.dart';
import 'package:myEduApp/View/ad_helper/nativeAds.dart';
import 'package:myEduApp/View/ad_helper/interstitialAds.dart';
import 'package:back_button_interceptor/back_button_interceptor.dart';

class Viewpdf extends StatefulWidget {
  final Future<String> futureUrl;
  final String num_sub, tri, level, years, subject, fileName;

  Viewpdf(
    this.futureUrl,
    this.num_sub,
    this.tri,
    this.level,
    this.years,
    this.subject,
    this.fileName, {
    Key? key,
  }) : super(key: key);

  @override
  State<Viewpdf> createState() => _ViewpdfState();
}

class _ViewpdfState extends State<Viewpdf> {
  late BuildContext backContext;
  final interstitlaAds _interstitialAds = interstitlaAds();
  final quotations _quotation = quotations();
  final Random _random = Random();
  late int _randomIndex; // store one random quote

  @override
  void initState() {
    super.initState();
    BackButtonInterceptor.add(myInterceptor);

    // Generate ONE random index at widget init
    _randomIndex = _random.nextInt(43);

    var myViewModel = Provider.of<MyViewModel>(context, listen: false);
    widget.futureUrl.then((url) async {
      myViewModel.startDownloading(url);
    });
  }

  @override
  void dispose() {
    BackButtonInterceptor.remove(myInterceptor);
    super.dispose();
  }

  bool myInterceptor(bool stopDefaultButtonEvent, RouteInfo info) {
    info.currentRoute(context);
    Navigator.pop(context);
    try {
      _interstitialAds.interstitialAd?.show();
    } catch (_) {}
    return true;
  }

  void _onBack() {
    Navigator.pop(context);
    try {
      _interstitialAds.interstitialAd?.show();
    } catch (_) {}
  }

  CupertinoNavigationBar _buildNavigationBar(MyViewModel vm) {
    String fullPathFile =
        '${widget.level}/${widget.years}/${widget.subject}/${widget.tri}';
    String link = widget.fileName.split("/").last;

    return CupertinoNavigationBar(
      middle: Text(
        widget.tri != 'xmore' ? 'النموذج رقم ${widget.num_sub}' : widget.num_sub,
        style: TextStyle(
          fontFamily: 'Kufi',
          fontWeight: FontWeight.w600,
          color: Theme.of(context).brightness == Brightness.dark ? CupertinoColors.white : CupertinoColors.black,
          decoration: TextDecoration.none,
        ),
      ),
      leading: CupertinoNavigationBarBackButton(
        color: Theme.of(context).brightness == Brightness.dark ? CupertinoColors.white : CupertinoColors.black,
        onPressed: _onBack,
      ),
      trailing: CupertinoButton(
        padding: EdgeInsets.zero,
        child: Icon(
          CupertinoIcons.arrow_down_to_line,
          color: Theme.of(context).brightness == Brightness.dark ? CupertinoColors.white : CupertinoColors.black,
        ),
        onPressed: () {
          if (widget.tri != "") {
            vm.savingFile(fullPathFile, link, context);
          } else {
            vm.savingFileBEM(context, fullPathFile, link);
          }
        },
      ),
      backgroundColor: Theme.of(context).brightness == Brightness.dark ? CupertinoColors.black : const Color(0xFFF2F2F7).withOpacity(0.9),
      border: null,
    );
  }

  Widget _buildLoading(MyViewModel vm) {
    double progress = vm.getDownloadProgress() / 100;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          elevation: 6,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'جاري تحضير الملف',
                  style: TextStyle(
                    fontFamily: 'Kufi',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                LinearPercentIndicator(
                  lineHeight: 10,
                  percent: progress,
                  barRadius: const Radius.circular(20),
                  backgroundColor: Colors.grey.shade300,
                  progressColor: CupertinoColors.activeBlue,
                ),
                const SizedBox(height: 12),
                Text(
                  '${vm.getDownloadProgress()}%',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  _quotation.getQutation(_randomIndex),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Kufi',
                    fontSize: 14,
                    color: CupertinoColors.systemGreen,
                  ),
                ),
                const SizedBox(height: 20),
                const nativeAds(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    backContext = context;
    return Consumer<MyViewModel>(
      builder: (context, vm, _) {
        return CupertinoPageScaffold(
          backgroundColor: const Color(0xFF1C1C1E),
          navigationBar: _buildNavigationBar(vm),
          child: SafeArea(
            child: vm.getDownloadProgress() < 100
                ? _buildLoading(vm)
                : PdfView(
                    path:
                        '/storage/emulated/0/Android/data/com.Moyenne.ExamensDZ/files/myDownload.pdf',
                  ),
          ),
        );
      },
    );
  }
}
