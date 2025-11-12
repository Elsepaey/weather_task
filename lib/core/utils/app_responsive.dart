import 'package:flutter/material.dart';

extension DoubleExt on double {
  double h(BuildContext context) => AppResponsive.getHeight(this, context);
  double w(BuildContext context) => AppResponsive.getWidth(this, context);
  double s(BuildContext context) => AppResponsive.getSize(this, context);
  double hRatio(BuildContext context) => AppResponsive.getHeightRatio(this, context);
  double wRatio(BuildContext context) => AppResponsive.getWidthRatio(this, context);
}

extension IntegerExt on int {
  double h(BuildContext context) => AppResponsive.getHeight(toDouble(), context);
  double w(BuildContext context) => AppResponsive.getWidth(toDouble(), context);
  double s(BuildContext context) => AppResponsive.getSize(toDouble(), context);
  double hRatio(BuildContext context) => AppResponsive.getHeightRatio(toDouble(), context);
  double wRatio(BuildContext context) => AppResponsive.getWidthRatio(toDouble(), context);
}
class AppResponsive {
  static const double appHeightXD = 788;
  static const double appWidthXD = 375;

  static double getHeight(double height, BuildContext context) {
    final currentHeight = MediaQuery.of(context).size.height;
    return (height / appHeightXD) * currentHeight;
  }

  static double getHeightRatio(double ratio, BuildContext context) {
    return ratio * MediaQuery.of(context).size.height;
  }

  static double getWidthRatio(double ratio, BuildContext context) {
    return ratio * MediaQuery.of(context).size.width;
  }

  static double getWidth(double width, BuildContext context) {
    final currentWidth = MediaQuery.of(context).size.width;
    return (width / appWidthXD) * currentWidth;
  }

  static double getSize(double size, BuildContext context) {
    final currentWidth = MediaQuery.of(context).size.width;
    var responsiveSize = (size / appWidthXD) * currentWidth;
    var lowerLimit = size * 0.5;
    var upperLimit = size * 2.5;
    return responsiveSize.clamp(lowerLimit, upperLimit);
  }
}