import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_online_c19/model/hadeth.dart';
import 'package:islami_online_c19/model/hadeth_details_args.dart';
import 'package:islami_online_c19/ui/home/tabs/hadeth/hadeth_text_widget.dart';
import 'package:islami_online_c19/utils/app_assets.dart';
import 'package:islami_online_c19/utils/app_colors.dart';
import 'package:islami_online_c19/utils/app_routes.dart';
import 'package:islami_online_c19/utils/app_styles.dart';

class HadethItem extends StatefulWidget {
  final int index;

  HadethItem({super.key, required this.index});

  @override
  State<HadethItem> createState() => _HadethItemState();
}

class _HadethItemState extends State<HadethItem> {
  Hadeth? hadeth;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadHadethFile();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return InkWell(
      onTap: () {
        //todo: navigate to hadeth details screen
        Navigator.of(context).pushNamed(
          AppRoutes.hadethDetailsRouteName,
          arguments: HadethDetailsArgs(hadeth: hadeth, index: widget.index),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          image: DecorationImage(image: AssetImage(AppAssets.hadethBackground)),
          color: AppColors.primaryColor,
        ),
        margin: EdgeInsets.only(bottom: height * 0.01),
        child: hadeth == null
            ? Center(
                child: CircularProgressIndicator(color: AppColors.blackBgColor),
              )
            : Column(
                children: [
                  Stack(
                    alignment: AlignmentGeometry.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.02,
                          vertical: height * 0.01,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(AppAssets.hadethLeftCorner),
                            Image.asset(AppAssets.hadethRightCorner),
                          ],
                        ),
                      ),
                      Expanded(
                        child: HadethTextWidget(
                          text: hadeth?.title ?? '',
                          textStyle: AppStyles.bold24Black,
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: HadethTextWidget(
                      text: hadeth?.content ?? '',
                      textStyle: AppStyles.bold16Black,
                    ),
                  ),
                  Image.asset(AppAssets.hadethMosque),
                ],
              ),
      ),
    );
  }

  void loadHadethFile() async {
    String hadethContent = await rootBundle.loadString(
      'assets/files/hadeeth/h${widget.index}.txt',
    );
    int hadethFileIndex = hadethContent.indexOf('\n');
    String title = hadethContent.substring(0, hadethFileIndex);
    String content = hadethContent.substring(hadethFileIndex + 1);
    hadeth = Hadeth(title: title, content: content);
    Future.delayed(Duration(seconds: 1), () => setState(() {}));
  }
}

/*
Column(
        children: [
          Padding(
            padding:  EdgeInsets.symmetric(
              horizontal: width*0.02,
              vertical: height*0.01
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(AppAssets.hadethLeftCorner,
                width: width*0.16,),
                Expanded(child: HadethTextWidget(text: hadeth?.title??'', textStyle: AppStyles.bold24Black)),
                Image.asset(AppAssets.hadethRightCorner,
                  width: width*0.16,),

              ],
            ),
          ),
          Expanded(child: HadethTextWidget(text: hadeth?.content??'',
              textStyle: AppStyles.bold16Black)),
          Image.asset(AppAssets.hadethMosque)
        ],
      )
 */
