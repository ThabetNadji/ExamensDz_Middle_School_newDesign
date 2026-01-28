import 'package:flutter/widgets.dart';

// ignore: camel_case_types
class devicesType {
  String getDeviceType(BuildContext context) {
    final MediaQueryData data = MediaQueryData.fromView(View.of(context));
    final double devicePixelRatio = data.devicePixelRatio;
    final Size size = data.size;

    if (devicePixelRatio < 2 && (size.width >= 1000 || size.height >= 1000)) {
      return 'isTablet';
    } else if (devicePixelRatio == 2 &&
        (size.width >= 1920 || size.height >= 1920)) {
      return 'isTablet';
    } else {
      return 'isPhone';
    }
  }
}
