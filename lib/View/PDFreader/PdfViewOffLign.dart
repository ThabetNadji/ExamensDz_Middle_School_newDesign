import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ModernPdfViewer.dart';

class PdfViewOffLign extends StatefulWidget {
  final String path, fileName, tri;
  PdfViewOffLign(
      {Key? key, required this.path, required this.fileName, required this.tri})
      : super(key: key);
  @override
  _PdfViewState createState() => _PdfViewState();
}

class _PdfViewState extends State<PdfViewOffLign> {
  @override
  Widget build(BuildContext context) {
    String s = widget.path.split('/').last;
    String finaleName = s.substring(0, s.indexOf('.pdf'));

    return ModernPdfViewer(
      title: widget.tri != 'xmore' ? widget.fileName : finaleName,
      filePath: widget.path,
    );
  }
}
