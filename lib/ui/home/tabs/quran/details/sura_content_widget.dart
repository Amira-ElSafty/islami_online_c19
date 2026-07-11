import 'package:flutter/material.dart';
import 'package:islami_online_c19/utils/app_styles.dart';

class SuraContentWidget extends StatelessWidget {
  final String content;

  const SuraContentWidget({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Text(
      content,
      textAlign: TextAlign.center,
      textDirection: TextDirection.rtl,
      style: AppStyles.bold20Primary,
    );
  }
}
