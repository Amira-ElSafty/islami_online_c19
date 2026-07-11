import 'package:flutter/material.dart';

class HadethTextWidget extends StatelessWidget {
  final String text;

  final TextStyle textStyle;

  const HadethTextWidget({
    super.key,
    required this.text,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.02),
      child: Text(text, textAlign: TextAlign.center, style: textStyle),
    );
  }
}
