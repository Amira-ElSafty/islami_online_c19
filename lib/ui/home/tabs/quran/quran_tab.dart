import 'package:flutter/material.dart';
import 'package:islami_online_c19/ui/home/tabs/quran/sura_widget.dart';
import 'package:islami_online_c19/utils/app_assets.dart';
import 'package:islami_online_c19/utils/app_colors.dart';
import 'package:islami_online_c19/utils/app_routes.dart';
import 'package:islami_online_c19/utils/app_styles.dart';

class QuranTab extends StatelessWidget {
  const QuranTab({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Column(
        spacing: height * 0.02,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            cursorColor: AppColors.primaryColor,
            style: AppStyles.bold16White,
            decoration: InputDecoration(
              enabledBorder: builtTextFieldDecoration(),
              focusedBorder: builtTextFieldDecoration(),
              prefixIcon: Image.asset(AppAssets.iconSearch),
              hintText: 'Sura Name',
              hintStyle: AppStyles.bold16White,
            ),
          ),
          Text('Most Recently', style: AppStyles.bold16White),
          SizedBox(
            height: height * 0.18,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColors.primaryColor,
                  ),
                  child: Row(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Al-Anbiya', style: AppStyles.bold24Black),
                          Text('الأنبياء', style: AppStyles.bold24Black),
                          Text('112 Verses', style: AppStyles.bold14Black),
                        ],
                      ),
                      Image.asset(AppAssets.mostRecent),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(width: width * 0.04);
              },
              itemCount: 10,
            ),
          ),
          Text('Suras List', style: AppStyles.bold16White),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    //todo: navigate to sura details screen
                    Navigator.of(context).pushNamed(
                      AppRoutes.suraDetails1RouteName,
                      arguments: index,
                    );
                  },
                  child: SuraWidget(index: index),
                );
              },
              separatorBuilder: (context, index) {
                return Divider(
                  color: AppColors.whiteColor,
                  thickness: 2,
                  height: height * 0.03,
                  indent: width * 0.06,
                  endIndent: width * 0.06,
                );
              },
              itemCount: 114,
            ),
          ),
        ],
      ),
    );
  }

  OutlineInputBorder builtTextFieldDecoration() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColors.primaryColor, width: 2),
    );
  }
}
