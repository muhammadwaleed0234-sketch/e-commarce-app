import 'package:flutter/material.dart';

class CustomElevated extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? bgColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? borderRadius;
  final Color? borderColor;


  const CustomElevated({
    super.key,

    required this.text,
    this.onPressed,
    this.bgColor = Colors.red,
    this.textColor = Colors.white,
    this.width = 343,
    this.height = 48,
    this.fontSize,
    this.fontWeight,
    this.borderRadius,
    this.borderColor,

  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(borderRadius ?? 30),
            side: BorderSide(
              color: borderColor ?? Colors.transparent,
            )

          ),
        ),
        child: Text(
          text,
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
