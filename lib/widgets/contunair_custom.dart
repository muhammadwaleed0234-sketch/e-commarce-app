import 'package:flutter/material.dart';

class ContunairCustom extends StatelessWidget {
  double height;
  double width;
  Color? color;
  BorderRadiusGeometry? radius;
  IconData? icon;
  Color? iconColor;
  double? iconSize;
  String? text;
  double? fontSize;
  FontWeight? fontWeight;
  Color? textColor;
  Widget? child;
  List<Widget>? childern;

   ContunairCustom({
    super.key,
    required this.height,
    required this.width,
    this.color,
    this.radius,
     this.icon,
     this.iconColor,
     this.iconSize,
    this.text,
    this.fontSize,
    this.fontWeight,
    this.textColor,
     this.child,
     this.childern,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color,
        borderRadius: radius,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(text??"",style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: fontWeight,
                  color: textColor),),
              Icon(icon,size: iconSize,color: iconColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
