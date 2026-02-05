import 'package:flutter/material.dart';

class CustomImage extends StatelessWidget {
  final String image;
  final double? radius;
  final Color? color;
  final double? width;
  final double? height;
  final String? text;
  final Color? textColor;
  final double? fontSize;

  const CustomImage({
    super.key,
    required this.image,
    this.radius,
    this.color,
    this.width,
    this.height,
    this.text,
    this.textColor,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: height,
          width: width,
          child: Stack(
            children: [
              Image.asset(
                image,
                width: width,
                height: height,
                fit: BoxFit.cover,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
