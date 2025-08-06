import 'package:flutter/material.dart';
import 'package:colorprovider/changecolor_provider.dart';
import 'package:provider/provider.dart';

class ChangecolorScreen extends StatefulWidget {
  const ChangecolorScreen({super.key});

  @override
  State<ChangecolorScreen> createState() => _ChangecolorScreenState();
}

class _ChangecolorScreenState extends State<ChangecolorScreen> {
  @override
  Widget build(BuildContext context) {
    final colorchangeprovider = Provider.of<ColorChangeProvider>(context);
    return Scaffold(
      backgroundColor: colorchangeprovider.backgroundColor,
      appBar: AppBar(title: Text("Change Color Screen")),
      body: Center(
        child: GestureDetector(
          onTap: colorchangeprovider.changeColor,
          child: Text("Tap me to change color", style: TextStyle(color: colorchangeprovider.textColor)),
        ), 
      ));
  }
}
