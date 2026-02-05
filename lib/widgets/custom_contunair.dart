import 'package:flutter/material.dart';

class CustomContunair extends StatelessWidget {
  double height;
  double width;
  Color? containerColor;
  BorderRadius? radius;
  BoxBorder? border;
  String? image;
  String? text;
  Color? textColor;
  double? fontSize;
  Color? borderColor;
  double? borderWidth;
  Decoration? boxDecoration;
  FontWeight? fontWeight;

  CustomContunair({
    super.key,

    required this.height,
    required this.width,
    this.containerColor,
    this.textColor = Colors.white,
    this.radius,
    this.border,
    this.image,
    this.text,
    this.fontSize,
    this.borderColor,
    this.boxDecoration,
    this.borderWidth,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: borderColor ?? Colors.transparent),
        color: containerColor,
        image: DecorationImage(image: AssetImage(image ?? "")),
      ),
      child: Center(
        child: Text(
          text ?? "",
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
