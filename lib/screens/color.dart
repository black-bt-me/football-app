import 'package:flutter/material.dart';

Color getContrastingTextColor(Color backgroundColor) {
  double luminance = backgroundColor.computeLuminance();
  return luminance < 0.5 ? Colors.white : Colors.black;
}
