import 'package:flutter/material.dart';
import 'package:islami_online_c19/model/hadeth_details_args.dart';
import 'package:islami_online_c19/ui/home/tabs/hadeth/hadeth_text_widget.dart';
import 'package:islami_online_c19/utils/app_assets.dart';
import 'package:islami_online_c19/utils/app_colors.dart';
import 'package:islami_online_c19/utils/app_styles.dart';

class HadethDetailsScreen extends StatefulWidget {
  HadethDetailsScreen({super.key});

  @override
  State<HadethDetailsScreen> createState() => _HadethDetailsScreenState();
}

class _HadethDetailsScreenState extends State<HadethDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var args = ModalRoute.of(context)?.settings.arguments as HadethDetailsArgs;
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        backgroundColor: AppColors.blackColor,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.primaryColor),
        title: Text('Hadith ${args.index}', style: AppStyles.bold20Primary),
      ),
      body: Column(
        spacing: height * 0.02,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(AppAssets.leftCornerImage),
                Expanded(
                  child: HadethTextWidget(
                    text: args.hadeth?.title ?? '',
                    textStyle: AppStyles.bold24Primary,
                  ),
                ),
                Image.asset(AppAssets.rightCornerImage),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              child: SingleChildScrollView(
                child: HadethTextWidget(
                  text: args.hadeth?.content ?? '',
                  textStyle: AppStyles.bold20Primary,
                ),
              ),
            ),
          ),
          Image.asset(AppAssets.mosqueImage),
        ],
      ),
    );
  }
}
