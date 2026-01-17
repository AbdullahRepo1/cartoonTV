
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/appNamed.dart';
import '../../themes/colors.dart';
import '../../themes/distanceAndSize.dart';
import '../../themes/textStyle.dart';
import 'button.dart';

Future<dynamic> confirmDeletion({required Function action}){
  return  Get.bottomSheet(
      persistent: true,
      isDismissible: false,
      Container(
      decoration: const BoxDecoration(
      borderRadius: DistanceAndSize.bottomSheetBorderRadius,
      color:AppColors.edgesColor,
  ),
  padding:const EdgeInsets.symmetric(horizontal: DistanceAndSize.bottomSheetPadding),
  height: DistanceAndSize.bottomSheetHeight,
  width:double.infinity,
        child: Column(
          children: [
            Container(
              padding:const EdgeInsets.only(top: 50,bottom: 30),
               child: const Text(AppNamed.confirmText,
               style: TextStyle(
                 color: AppColors.selectedPageIconColor,
                 fontSize: AppTextStyle.carouselTextSize,
                 fontWeight: FontWeight.bold,
               ),
               ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ConfirmAction(
                    action: (){
                  Get.back(canPop: true);
                },
                name:AppNamed.no,
                color: AppColors.circularIndicatorColor,
                ),
                ConfirmAction(
                    action: (){
                      action();
                    },
                    name:AppNamed.yes,
                    color:AppColors.error,
                ),
              ],
            )
          ],
        ),
      )
  );
}