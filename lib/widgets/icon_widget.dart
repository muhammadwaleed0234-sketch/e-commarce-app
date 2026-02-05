import 'package:flutter/material.dart';

class IconWidget extends StatelessWidget {

  IconData icon;
  double? size;
  Color? color;
  VoidCallback ? onTap;

  IconWidget({
    super.key,
    required this.icon,
    this.size,
    this.color,
    this.onTap,

  });

  @override
  Widget build(BuildContext context) {
    return Icon(
     icon,
      size: size,
      color: color,


    );

  }
}

