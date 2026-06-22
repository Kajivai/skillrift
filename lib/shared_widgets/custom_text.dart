import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  CustomText({
    super.key,
    required this.dataStr,
    this.color,
    required this.fontWeight,
    required this.fontSize,
    this.letterSpacing,
    this.maxLines,
    this.wordSpacing,
    this.overflow,
    this.decoration,
    this.textAlign,
  });
  String? dataStr;
  Color? color;
  FontWeight? fontWeight;
  double? fontSize, letterSpacing, wordSpacing;
  TextDecoration? decoration;
  TextOverflow? overflow;
  int? maxLines;
  TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      dataStr!,
      style: TextStyle(
        color: color ?? Colors.black,
        fontWeight: fontWeight ?? .w400,
        fontSize: fontSize ?? 12,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        decoration: decoration ?? .none,
        decorationColor: color,
        decorationThickness: 2,
        overflow: overflow,
      ),
      overflow: overflow,
      maxLines: maxLines,
      textAlign: textAlign,
    );
  }
}
