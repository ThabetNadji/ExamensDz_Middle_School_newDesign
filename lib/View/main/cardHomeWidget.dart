import 'package:flutter/material.dart';

import 'branch.dart';

class cardHomeWidget extends StatefulWidget {
  final String image, textDetail, textButton, year, level;

  cardHomeWidget(
      this.image, this.textDetail, this.textButton, this.year, this.level);

  @override
  _cardHomeWidgetState createState() => _cardHomeWidgetState();
}

// ignore: camel_case_types
class _cardHomeWidgetState extends State<cardHomeWidget> {
  // ignore: non_constant_identifier_names
  String get_year() {
    return widget.year;
  }

  // ignore: non_constant_identifier_names
  String get_level() {
    return widget.level;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      height: 165,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Positioned(
              left: -10,
              bottom: -10,
              child: Opacity(
                opacity: 0.15,
                child: Image.asset(
                  widget.image,
                  height: 120,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    widget.textDetail,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 18,
                      fontFamily: 'DroidArabicKufi',
                      fontWeight: FontWeight.bold,
                      height: 1.4,
                    ),
                  ),
                  const Spacer(),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: InkWell(
                      onTap: () {
                        branch br = branch(get_year(), get_level());
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) => br,
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.arrow_back_ios_new,
                              size: 16,
                              color: Colors.green,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              widget.textButton,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.green,
                                fontFamily: 'DroidArabicKufi',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
