import 'dart:math';
import 'package:flutter/material.dart';

class ColorChangeProvider extends ChangeNotifier {
  Color backgroundColor = Colors.black;
  Color textColor = Colors.white;

  List<Color> colorList = [
    Colors.red,
    Colors.blue,
    Colors.pink,
    Colors.purple,
    Colors.green,
    Colors.yellow,
    Colors.orange,
    Colors.lightBlue,
    Colors.cyan,
    Colors.cyanAccent,
    Colors.brown
  ];

  void changeColor() {
    int index = Random().nextInt(colorList.length);
    backgroundColor = colorList[index];
    textColor = colorList[(index + 1) % colorList.length];
    notifyListeners();
  }
}
