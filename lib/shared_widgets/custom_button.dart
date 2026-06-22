import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  CustomButton({
    super.key,
    required this.onPressed,
    required this.btnName,
    this.backgroundColor,
    this.decoration,
    this.fontSize,
    this.fontWeight,
    this.letterSpacing,
    this.overflow,
    this.textColor,
    this.wordSpacing,
    this.icon,
    this.radius,
    this.height,
    this.width,
  });
  void Function()? onPressed;
  String? btnName;
  Color? backgroundColor, textColor;
  FontWeight? fontWeight;
  double? fontSize, letterSpacing, wordSpacing, width, height;
  TextDecoration? decoration;
  TextOverflow? overflow;
  Icon? icon;
  double? radius;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        fixedSize: (height == null || width == null)
            ? Size(MediaQuery.of(context).size.width, 45)
            : Size(width!, height!),
        backgroundColor: backgroundColor ?? Color(0xff3525CD),
        foregroundColor: textColor ?? Colors.white,
        textStyle: TextStyle(
          color: textColor ?? Colors.white,
          fontWeight: fontWeight ?? .bold,
          fontSize: fontSize ?? 16,
          letterSpacing: letterSpacing,
          wordSpacing: wordSpacing,
          decoration: decoration ?? .none,
          overflow: overflow,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: (radius == null)
              ? BorderRadius.circular(12)
              : BorderRadius.circular(radius!),
        ),
      ),
      child: (btnName != null && icon == null)
          ? Text(btnName!, textAlign: .center)
          : Row(
              mainAxisAlignment: .center,
              crossAxisAlignment: .center,
              children: [Text(btnName!), SizedBox(width: 10), ?icon],
            ),
    );
  }
}
