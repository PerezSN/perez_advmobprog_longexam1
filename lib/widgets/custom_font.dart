import 'package:flutter/material.dart';

class CustomFont extends StatelessWidget{
  const CustomFont(
  {super.key, 
  required this.text, 
  required this.fontSize, 
  required this.color,
  this.fontFamily = 'Frutiger',
  this.fontWeight = FontWeight.normal,
  this.textAlign = TextAlign.left,
  this.letterSpacing = 0.0,
  this.fontstyle = FontStyle.normal, required FontStyle fontStyle,
  });


  final String text;
  final double fontSize, letterSpacing;
  final Color color;
  final String fontFamily;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final FontStyle fontstyle;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
        letterSpacing: letterSpacing,
        fontStyle: fontstyle,
      ),
    );
  }
}