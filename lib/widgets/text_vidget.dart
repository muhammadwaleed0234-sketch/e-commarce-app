import 'package:flutter/material.dart';

class TextVidget extends StatelessWidget {
  String text;
   FontWeight? fontWeight;
   double fontsize;
   Color? color;

  TextVidget({super.key,
  required this.text,
    this. fontsize = 14,
    this.fontWeight = FontWeight.w500,
     this.color ,
  });

  @override
  Widget build(BuildContext context) {
    return Text(text,style: TextStyle(
      color: color,
      fontSize: fontsize,
      fontWeight: fontWeight,
    ));
  }
}
