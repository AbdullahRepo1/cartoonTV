
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:like_button/like_button.dart';

import '../../../../../controller/homeController.dart';
import '../../../../themes/colors.dart';

class LikeButtonBuilder extends StatelessWidget {
  List<int> aSeriesIndex ;
  HomeController homeController = Get.find<HomeController>();
  LikeButtonBuilder({super.key, required this.aSeriesIndex});

  @override
  Widget build(BuildContext context) {
    return Obx(
        (){
         return LikeButton(
          isLiked: homeController.series![aSeriesIndex[0]][aSeriesIndex[1]]
              .is_favorite.value,
          bubblesColor: const BubblesColor(dotPrimaryColor: AppColors.edgesColor,
              dotSecondaryColor: Color(0xff7579ff),
              dotThirdColor: Color(0xff252c42),
              dotLastColor: AppColors.selectedPageIconColor),
          circleColor: const CircleColor(
              start: AppColors.edgesColor, end: AppColors.textAndIconColor),
          bubblesSize: 60.0,
          onTap: (isLiked) async {
            // Get.snackbar(
            //   messageText:Text("تم إظافتة الى المفضلات بنجاح");
            homeController.loadAd();
            if (isLiked) {
              homeController.assignToLike(aSeriesIndex);
              return false;
            } else {
              await homeController.assignToLike(aSeriesIndex);
              return true;
            }
          }
        //onTap

      );
        }

    );


    //  return  Container();
  }


  }




