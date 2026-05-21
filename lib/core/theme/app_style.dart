import 'package:flutter/material.dart';

class AppStyle {
  AppStyle({Size? screenSize}) {
    if (screenSize == null) {
      scale = 1;
    } else {
      final currentScreen = screenSize.width < screenSize.height
          ? screenSize.width
          : screenSize.height;
      if (currentScreen > 1024) {
        scale = 1.14;
      } else if (currentScreen >= 768) {
        scale = 1.12;
      } else if (currentScreen >= 600) {
        scale = 1.04;
      } else if (currentScreen >= 480) {
        scale = 1.025;
      } else if (currentScreen >= 412) {
        scale = 1.01;
      } else if (currentScreen >= 360) {
        scale = 1;
      } else {
        scale = 0.85;
      }
    }
  }
  late double scale;
  late final text = _AppText(scale);
  late final insets = _Insets(scale);
  late final icon = _IconSize(scale);
  late final radius = _Radius(scale);
}

class _AppText {
  _AppText(this.scale);
  late double scale;

  late TextStyle regularXXS =
      TextStyle(fontFamily: 'Roboto-Regular', fontSize: 10 * scale);
  late TextStyle regularXS =
      TextStyle(fontFamily: 'Roboto-Regular', fontSize: 12 * scale);
  late TextStyle regularSmall =
      TextStyle(fontFamily: 'Roboto-Regular', fontSize: 14 * scale);
  late TextStyle regular =
      TextStyle(fontFamily: 'Roboto-Regular', fontSize: 16 * scale);
  late TextStyle regularMedium =
      TextStyle(fontFamily: 'Roboto-Regular', fontSize: 18 * scale);
  late TextStyle regularLarge =
      TextStyle(fontFamily: 'Roboto-Regular', fontSize: 20 * scale);
  late TextStyle regularXLarge =
      TextStyle(fontFamily: 'Roboto-Regular', fontSize: 22 * scale);
  late TextStyle regularXXLarge =
      TextStyle(fontFamily: 'Roboto-Regular', fontSize: 24 * scale);

  late TextStyle semiBoldXXS =
      TextStyle(fontFamily: 'Roboto-Medium', fontSize: 10 * scale);
  late TextStyle semiBoldXS =
      TextStyle(fontFamily: 'Roboto-Medium', fontSize: 12 * scale);
  late TextStyle semiBoldSmall =
      TextStyle(fontFamily: 'Roboto-Medium', fontSize: 14 * scale);
  late TextStyle semiBold =
      TextStyle(fontFamily: 'Roboto-Medium', fontSize: 16 * scale);
  late TextStyle semiBoldMedium =
      TextStyle(fontFamily: 'Roboto-Medium', fontSize: 18 * scale);
  late TextStyle semiBoldLarge =
      TextStyle(fontFamily: 'Roboto-Medium', fontSize: 20 * scale);
  late TextStyle semiXLarge =
      TextStyle(fontFamily: 'Roboto-Medium', fontSize: 22 * scale);
  late TextStyle semiBoldXXLarge =
      TextStyle(fontFamily: 'Roboto-Medium', fontSize: 24 * scale);

  late TextStyle boldXXS =
      TextStyle(fontFamily: 'Roboto-Bold', fontSize: 10 * scale);
  late TextStyle boldXS =
      TextStyle(fontFamily: 'Roboto-Bold', fontSize: 12 * scale);
  late TextStyle boldSmall =
      TextStyle(fontFamily: 'Roboto-Bold', fontSize: 14 * scale);
  late TextStyle bold =
      TextStyle(fontFamily: 'Roboto-Bold', fontSize: 16 * scale);
  late TextStyle boldMedium =
      TextStyle(fontFamily: 'Roboto-Bold', fontSize: 18 * scale);
  late TextStyle boldLarge =
      TextStyle(fontFamily: 'Roboto-Bold', fontSize: 20 * scale);
  late TextStyle boldXLarge =
      TextStyle(fontFamily: 'Roboto-Bold', fontSize: 22 * scale);
  late TextStyle boldXXLarge =
      TextStyle(fontFamily: 'Roboto-Bold', fontSize: 24 * scale);
  late TextStyle boldsuperLarge =
      TextStyle(fontFamily: 'Roboto-Bold', fontSize: 36 * scale);
}

class _Insets {
  _Insets(this.scale);
  late final double scale;
  late final xxs = 2.5 * scale;
  late final patternXs = 5.0; // Let's define the original double value
  late final xs = 5 * scale;
  late final sm = 8 * scale;
  late final rg = 10 * scale;
  late final md = 12 * scale;
  late final lg = 18 * scale;
  late final xl = 22 * scale;
  late final xxl = 26 * scale;
  late final sxl = 30 * scale;
}

class _Radius {
  _Radius(this.scale);
  late final double scale;
  late final sm = 8 * scale;
  late final md = 15 * scale;
  late final lg = 20 * scale;
  late final xl = 30 * scale;
  late final xxl = 40 * scale;
}

class _IconSize {
  _IconSize(this.scale);
  late final double scale;
  late final xxs = 15 * scale;
  late final xs = 20 * scale;
  late final sm = 25 * scale;
  late final rg = 30 * scale;
  late final md = 35 * scale;
  late final lg = 45 * scale;
  late final xl = 60 * scale;
}
