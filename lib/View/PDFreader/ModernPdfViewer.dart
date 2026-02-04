import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../main/app_colors.dart';

class ModernPdfViewer extends StatefulWidget {
  final String? filePath;
  final String? networkUrl;
  final String title;
  final bool isOnline;
  final List<Widget>? actions;

  const ModernPdfViewer({
    Key? key,
    this.filePath,
    this.networkUrl,
    required this.title,
    this.isOnline = false,
    this.actions,
  }) : super(key: key);

  @override
  State<ModernPdfViewer> createState() => _ModernPdfViewerState();
}

class _ModernPdfViewerState extends State<ModernPdfViewer> {
  late PdfViewerController _pdfViewerController;
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  PdfTextSearchResult _searchResult = PdfTextSearchResult();
  bool _isSearchVisible = false;
  bool _isNightMode = false;
  bool _isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    _pdfViewerController = PdfViewerController();
    super.initState();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleSearch() {
    if (_searchController.text.isNotEmpty) {
      _searchResult = _pdfViewerController.searchText(_searchController.text);
      if (_searchResult.totalInstanceCount == 0) {
        showCupertinoDialog(
          context: context,
          builder: (context) => CupertinoAlertDialog(
            title: const Text('لم يتم العثور على نتائج'),
            content: const Text('لم يتم العثور على النص المطابق. قد يكون الملف عبارة عن صورة ممسوحة ضوئياً ولا يحتوي على نص قابل للبحث.'),
            actions: [
              CupertinoDialogAction(
                child: const Text('حسناً'),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      }
      if (mounted) {
        setState(() {});
      }
    }
  }

  void _clearSearch() {
    _searchController.clear();
    _pdfViewerController.clearSelection();
    setState(() {
      _isSearchVisible = false;
      _searchResult = PdfTextSearchResult();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        backgroundColor: isDark ? AppColors.navBarBackground : const Color(0xFFF2F2F7).withOpacity(0.9),
        middle: _isSearchVisible 
          ? CupertinoSearchTextField(
              controller: _searchController,
              onSubmitted: (_) => _handleSearch(),
              placeholder: 'بحث في المستند...',
              style: TextStyle(
                color: isDark ? CupertinoColors.white : CupertinoColors.black,
                fontFamily: 'DroidArabicKufi',
              ),
            )
          : Text(
              widget.title,
              style: TextStyle(
                fontFamily: 'DroidArabicKufi',
                fontWeight: FontWeight.w600,
                color: isDark ? CupertinoColors.white : CupertinoColors.black,
              ),
            ),
        leading: _isSearchVisible 
          ? CupertinoButton(
              padding: EdgeInsets.zero,
              child: const Text('إلغاء'),
              onPressed: _clearSearch,
            )
          : null, // Default back button
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.actions != null && !_isSearchVisible)
              ...widget.actions!,
            if (!_isSearchVisible)
              CupertinoButton(
                padding: EdgeInsets.zero,
                child: Icon(
                  CupertinoIcons.search,
                  color: isDark ? CupertinoColors.white : CupertinoColors.activeBlue,
                ),
                onPressed: () {
                  setState(() {
                    _isSearchVisible = true;
                  });
                },
              ),
            if (_isSearchVisible) ...[
              CupertinoButton(
                padding: EdgeInsets.zero,
                child: const Icon(CupertinoIcons.chevron_up),
                onPressed: () {
                  _searchResult.previousInstance();
                },
              ),
              CupertinoButton(
                 padding: EdgeInsets.zero,
                child: const Icon(CupertinoIcons.chevron_down),
                onPressed: () {
                  _searchResult.nextInstance();
                },
              ),
            ],
            // Only show night mode toggle if not searching to save space
             if (!_isSearchVisible)
              CupertinoButton(
                padding: EdgeInsets.zero,
                child: Icon(
                  _isNightMode ? CupertinoIcons.sun_max : CupertinoIcons.moon,
                   color: isDark ? CupertinoColors.white : CupertinoColors.activeBlue,
                ),
                onPressed: () {
                  setState(() {
                    _isNightMode = !_isNightMode;
                  });
                },
              ),
          ],
        ),
      ),
      child: SafeArea(
        child: Stack(
          children: [
            ColorFiltered(
              colorFilter: _isNightMode 
                ? const ColorFilter.matrix([
                    -1,  0,  0, 0, 255,
                     0, -1,  0, 0, 255,
                     0,  0, -1, 0, 255,
                     0,  0,  0, 1,   0,
                  ])
                : const ColorFilter.mode(
                    Colors.transparent, 
                    BlendMode.multiply
                  ),
              child: widget.isOnline && widget.networkUrl != null
                ? SfPdfViewer.network(
                    widget.networkUrl!,
                    controller: _pdfViewerController,
                    key: _pdfViewerKey,
                    enableDoubleTapZooming: true,
                    enableTextSelection: true,
                    onDocumentLoaded: (details) {
                      setState(() {
                        _isLoading = false;
                      });
                    },
                    onDocumentLoadFailed: (details) {
                       setState(() {
                        _isLoading = false;
                      });
                      // Handle error
                    },
                  )
                : widget.filePath != null 
                  ? SfPdfViewer.file(
                      File(widget.filePath!),
                      controller: _pdfViewerController,
                      key: _pdfViewerKey,
                      enableDoubleTapZooming: true,
                      enableTextSelection: true,
                      onDocumentLoaded: (details) {
                        setState(() {
                          _isLoading = false;
                        });
                      },
                    )
                  : const Center(child: Text('No PDF Source')),
            ),
             if (_isLoading)
               Center(
                child: CupertinoActivityIndicator(
                  radius: 15,
                  color: isDark ? CupertinoColors.white : CupertinoColors.activeBlue,
                ),
              ),
            if (_isSearchVisible && _searchResult.hasResult)
              Positioned(
                bottom: 20,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: CupertinoColors.black.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${_searchResult.currentInstanceIndex} / ${_searchResult.totalInstanceCount}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
