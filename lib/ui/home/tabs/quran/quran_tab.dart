import 'package:flutter/material.dart';
import 'package:islami_online_c19/cache/shared_prefs_utils.dart';
import 'package:islami_online_c19/model/quran_resources.dart';
import 'package:islami_online_c19/ui/home/tabs/quran/most_recent_widget.dart';
import 'package:islami_online_c19/ui/home/tabs/quran/sura_widget.dart';
import 'package:islami_online_c19/utils/app_assets.dart';
import 'package:islami_online_c19/utils/app_colors.dart';
import 'package:islami_online_c19/utils/app_routes.dart';
import 'package:islami_online_c19/utils/app_styles.dart';

class QuranTab extends StatefulWidget {
  QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<int> filterList = List.generate(114,
        (index) => index,);

  /// 114

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: SingleChildScrollView(
        child: Column(
          spacing: height * 0.02,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              cursorColor: AppColors.primaryColor,
              style: AppStyles.bold16White,
              onChanged: (text) {
                //todo: search by sura name
                searchBySuraName(text);
              },
              decoration: InputDecoration(
                enabledBorder: builtTextFieldDecoration(),
                focusedBorder: builtTextFieldDecoration(),
                prefixIcon: Image.asset(AppAssets.iconSearch),
                hintText: 'Sura Name',
                hintStyle: AppStyles.bold16White,
              ),
            ),
            MostRecentWidget(),
            Text('Suras List', style: AppStyles.bold16White),
            filterList.isEmpty ?
            Center(child: Text('No Sura Name Found',
              style: AppStyles.bold20Primary,),)
                :
            ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    //todo: save last sura index
                    saveLastSuraIndex(filterList[index]);
                    //todo: navigate to sura details screen
                    Navigator.of(context).pushNamed(
                      AppRoutes.suraDetails1RouteName,
                      arguments: filterList[index],
                    );
                  },
                  child: SuraWidget(index: filterList[index]),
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
              itemCount: filterList.length,
            ),
          ],
        ),
      ),
    );
  }
  OutlineInputBorder builtTextFieldDecoration() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColors.primaryColor, width: 2),
    );
  }

  void searchBySuraName(String suraName) {
    List<int> searchList = [];
    for (int i = 0; i < QuranResources.englishQuranSuraList.length; i++) {
      /// toLowerCase() => Saba => saba
      /// toUpperCase() => Saba => SABA
      if (QuranResources.englishQuranSuraList[i].toLowerCase().
      contains(suraName.toLowerCase())) {
        searchList.add(i);
      }
      if (QuranResources.arabicQuranSuraList[i].contains(suraName)) {
        searchList.add(i);
      }
    }
    filterList = searchList;
    setState(() {

    });
  }
}
