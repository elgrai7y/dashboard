import 'package:flutter/cupertino.dart';

class SizeConfig {
  static double? screenWidth;
  static double? screenHeight;
  static double? defaultSize;
  static Orientation? orientation;
  static double? horizontalPadding;
  static double? bottomPadding;


  void init(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = (MediaQuery.of(context).size.height);
    orientation = MediaQuery.of(context).orientation;
    bottomPadding=24.0;
    horizontalPadding=16;
    defaultSize = orientation == Orientation.landscape
        ? screenHeight! * .024
        : screenWidth! * .024;


  }

}
