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
import '../main/app_colors.dart';
import 'ModernPdfViewer.dart';
import 'dart:ui';
import 'package:flutter/cupertino.dart';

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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    String fullPathFile =
        '${widget.level}/${widget.years}/${widget.subject}/${widget.tri}';
    String link = widget.fileName.split("/").last;

    return CupertinoNavigationBar(
      middle: Text(
        widget.tri != 'xmore' ? 'النموذج رقم ${widget.num_sub}' : widget.num_sub,
        style: TextStyle(
          fontFamily: 'DroidArabicKufi',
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
      backgroundColor: isDark ? AppColors.navBarBackground : const Color(0xFFF2F2F7).withOpacity(0.9),
      border: null,
    );
  }

Widget _buildLoading(MyViewModel vm) {
  double progress = vm.getDownloadProgress() / 100;
  
  return Center(
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.15),
                  Colors.white.withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
                BoxShadow(
                  color: Colors.white.withOpacity(0.1),
                  blurRadius: 0,
                  offset: const Offset(0, -1),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Animated icon with glow effect - ORANGE
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(seconds: 2),
                    builder: (context, value, child) {
                      return Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.orange.withOpacity(0.2),
                              Colors.orange.withOpacity(0.1),
                            ],
                          ),
                          border: Border.all(
                            color: Colors.orange.withOpacity(0.3),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.orange.withOpacity(0.3 * value),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.download_rounded,
                          size: 48,
                          color: Colors.orange,
                        ),
                      );
                    },
                    onEnd: () => setState(() {}),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Title - ORANGE
                  const Text(
                    'جاري تحضير الملف',
                    style: TextStyle(
                      fontFamily: 'DroidArabicKufi',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.orange,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Modern progress bar with glass effect - ORANGE
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.black.withOpacity(0.2),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.15),
                        width: 0.5,
                      ),
                    ),
                    child: Stack(
                      children: [
                        // Background track
                        Container(
                          height: 12,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white.withOpacity(0.1),
                          ),
                        ),
                        // Progress bar with orange gradient
                        FractionallySizedBox(
                          widthFactor: progress,
                          child: Container(
                            height: 12,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                colors: [
                                  Colors.orange.shade400,
                                  Colors.orange.shade600,
                                ],
                              ),
                              border: Border.all(
                                color: Colors.orange.withOpacity(0.5),
                                width: 0.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.orange.withOpacity(0.4),
                                  blurRadius: 8,
                                  offset: const Offset(0, 0),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Percentage with animated counter - ORANGE
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.orange.withOpacity(0.2),
                              Colors.orange.withOpacity(0.1),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.orange.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.speed_rounded,
                              size: 16,
                              color: Colors.orange,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${vm.getDownloadProgress()}%',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Colors.orange,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Divider with gradient
                  Container(
                    height: 0.5,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          Colors.white.withOpacity(0.2),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Quote with icon - WHITE (kept as is)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.15),
                        width: 0.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.2),
                              width: 0.5,
                            ),
                          ),
                          child: const Icon(
                            Icons.format_quote_rounded,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _quotation.getQutation(_randomIndex),
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              fontFamily: 'DroidArabicKufi',
                              fontSize: 13,
                              color: Colors.white.withOpacity(0.9),
                              height: 1.5,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Native ads
                  const nativeAds(),
                ],
              ),
            ),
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
       final isDark = Theme.of(context).brightness == Brightness.dark;
       String fullPathFile =
           '${widget.level}/${widget.years}/${widget.subject}/${widget.tri}';
       String link = widget.fileName.split("/").last;

        if (vm.getDownloadProgress() < 100) {
          return CupertinoPageScaffold(
            backgroundColor: AppColors.mainBackground,
            navigationBar: _buildNavigationBar(vm),
            child: SafeArea(
              child: _buildLoading(vm),
            ),
          );
        } else {
          return ModernPdfViewer(
            title: widget.tri != 'xmore' ? 'النموذج رقم ${widget.num_sub}' : widget.num_sub,
            filePath: '/storage/emulated/0/Android/data/com.Moyenne.ExamensDZ/files/myDownload.pdf',
            actions: [
               CupertinoButton(
                padding: EdgeInsets.zero,
                child: Icon(
                  CupertinoIcons.arrow_down_to_line,
                  color: isDark ? CupertinoColors.white : CupertinoColors.activeBlue,
                ),
                onPressed: () {
                  if (widget.tri != "") {
                    vm.savingFile(fullPathFile, link, context);
                  } else {
                    vm.savingFileBEM(context, fullPathFile, link);
                  }
                },
              ),
            ],
          );
        }
      },
    );
  }
}
