import 'package:flutter/material.dart';
import 'package:myEduApp/View/EndEduc/listCoursesBem.dart';

class branch extends StatefulWidget {
  final String year, level;

  branch(this.year, this.level);

  @override
  _brachState createState() => _brachState();
}

class _brachState extends State<branch> {
  @override
  Widget build(BuildContext context) {
    if (widget.year == 'bem') {
      return listCoursesBem(widget.year, widget.level);
    }
    return Container();
  }
}
