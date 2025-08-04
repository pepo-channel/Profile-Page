import 'dart:ui';

import 'package:flutter/material.dart';

class ColorData {
  static const blue = Color(0xff265ed7);
  static const darkblue = Color(0xff32304d);
  static const box = Color(0xffe4f2fd);
  static const green = Color(0xff4cb050);
}

class AssetsData {
  static const doc_pic = 'assets/imgs/doctor-pic.jpg';
}

class Helper {
  static var Ktxtbig = TextStyle(fontWeight: FontWeight.bold, fontSize: 20);
  static var Ktxtmed = TextStyle(fontSize: 18, color: Colors.blueGrey);
  static var Ktxtsm = TextStyle(fontSize: 14, color: Colors.black87);
  static var K10Height = SizedBox(height: 10);
  static var K15padding = EdgeInsets.all(15);
  static var Kradius = BorderRadius.circular(15);
}
