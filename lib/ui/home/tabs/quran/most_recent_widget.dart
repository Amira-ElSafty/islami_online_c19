import 'package:flutter/material.dart';
import 'package:islami_online_c19/model/quran_resources.dart';
import 'package:islami_online_c19/providers/most_recent_provider.dart';
import 'package:islami_online_c19/utils/app_assets.dart';
import 'package:islami_online_c19/utils/app_colors.dart';
import 'package:islami_online_c19/utils/app_routes.dart';
import 'package:islami_online_c19/utils/app_styles.dart';
import 'package:provider/provider.dart';

class MostRecentWidget extends StatefulWidget {
  MostRecentWidget({super.key});

  @override
  State<MostRecentWidget> createState() => _MostRecentWidgetState();
}

class _MostRecentWidgetState extends State<MostRecentWidget> {

  late MostRecentProvider mostRecentProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //todo: this bloc of code can be executed before build
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      //todo: this bloc of code can be executed after build
      mostRecentProvider.getMostRecentList();
    },);
  }


  @override
  Widget build(BuildContext context) {
    var height = MediaQuery
        .of(context)
        .size
        .height;
    var width = MediaQuery
        .of(context)
        .size
        .width;
    mostRecentProvider = Provider.of<MostRecentProvider>(context);
    return Visibility(
      visible: mostRecentProvider.mostRecentList.isNotEmpty,
      child: Column(
        spacing: height * 0.01,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Most Recently', style: AppStyles.bold16White),
          SizedBox(
            height: height * 0.18,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    //todo: navigate to sura details screen
                    Navigator.of(context).pushNamed(
                        AppRoutes.suraDetails1RouteName,
                        arguments: mostRecentProvider.mostRecentList[index]);
                  },
                  child: Container(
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
                            Text(QuranResources
                                .englishQuranSuraList[mostRecentProvider
                                .mostRecentList[index]],
                                style: AppStyles.bold24Black),
                            Text(QuranResources
                                .arabicQuranSuraList[mostRecentProvider
                                .mostRecentList[index]],
                                style: AppStyles.bold24Black),
                            Text('${QuranResources
                                .ayaNumberList[mostRecentProvider
                                .mostRecentList[index]]} Verses',
                                style: AppStyles.bold14Black),
                          ],
                        ),
                        Image.asset(AppAssets.mostRecent),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(width: width * 0.04);
              },
              itemCount: mostRecentProvider.mostRecentList.length,
            ),
          ),
        ],
      ),
    );
  }
}
