import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_online_c19/model/quran_resources.dart';
import 'package:islami_online_c19/ui/home/tabs/quran/details/sura_item_widget.dart';
import 'package:islami_online_c19/utils/app_assets.dart';
import 'package:islami_online_c19/utils/app_colors.dart';
import 'package:islami_online_c19/utils/app_styles.dart';

class SuraDetailsScreen extends StatefulWidget {
  SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses = [];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    int index = ModalRoute.of(context)?.settings.arguments as int;
    if (verses.isEmpty) {
      loadSuraFile(index);
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.blackColor,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.primaryColor),
        title: Text(
          QuranResources.englishQuranSuraList[index],
          style: AppStyles.bold20Primary,
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: AppColors.blackColor,
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(AppAssets.detailsBg),
          ),
        ),
        child: Column(
          spacing: height * 0.04,
          children: [
            SizedBox(height: height * 0.001,),
            Text(
              QuranResources.arabicQuranSuraList[index],
              style: AppStyles.bold24Primary,
            ),
            Expanded(
              child: verses.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    )
                  : ListView.separated(
                      itemBuilder: (context, index) {
                        return SuraItemWidget(
                          content: verses[index],
                          index: index,
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: height * 0.02);
                      },
                      itemCount: verses.length,
                    ),
            ),
            SizedBox(height: height * 0.08,)
          ],
        ),
      ),
    );
  }

  void loadSuraFile(int index) async {
    String fileContent = await rootBundle.loadString(
      'assets/files/quran/${index + 1}.txt',
    );
    List<String> lines = fileContent.split('\n');
    verses = lines;
    await Future.delayed(Duration(seconds: 1));
    setState(() {});
  }
}
