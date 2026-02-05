import 'package:flutter/material.dart';

class TextFildWidget extends StatelessWidget {
  final TextEditingController controller;
  final String? labelText;
  final Color? textColor;
  final double fontSize;
  final FontWeight fontWeight;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? lIcon;
  final Widget? RIcon;
  final Color? fillColor;
  final Border? border;
  final Color? borderColor;
  final double? borderRadius;

  const TextFildWidget({
    super.key,
    required this.controller,
    this.labelText,
    this.fontSize = 12,
    this.fontWeight = FontWeight.normal,
    this.obscureText = false,
    this.keyboardType,
    this.lIcon,
    this.RIcon,
    this.fillColor = Colors.white,
    this.border,
    this.borderColor,
    this.textColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: keyboardType,
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        filled: true,
        fillColor: fillColor,
        prefixIcon: lIcon,
        suffixIcon: RIcon,
        border: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor ?? Colors.white),
        ),
        labelText: labelText,enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 12),
          borderSide: BorderSide(
            color: borderColor ?? Colors.white,width: 2,
          )
      ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 13),
          borderSide: BorderSide(
            color: borderColor ?? Colors.grey,
            width: 1,
          ),
        )
      ),
      style: TextStyle(color: textColor, fontWeight: fontWeight, fontSize: fontSize,),
    );
  }
}
