import 'package:flutter/material.dart';
import 'package:islami_online_c19/utils/app_colors.dart';
import 'package:islami_online_c19/utils/app_styles.dart';

class SuraItemWidget extends StatelessWidget {
  final String content;

  final int index;

  const SuraItemWidget({super.key, required this.content, required this.index});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery
        .of(context)
        .size
        .width;

    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: width * 0.04
      ),
      padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.02),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.primaryColor, width: 2),
      ),
      child: Text(
        '$content [ ${index + 1} ]',
        textAlign: TextAlign.center,
        textDirection: TextDirection.rtl,
        style: AppStyles.bold20Primary,
      ),
    );
  }
}
