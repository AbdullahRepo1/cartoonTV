
import 'package:cartoon_tv/model/parts.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../binding/playlistBinding.dart';
import '../../../controller/homeController.dart';
import '../../PlayList/playList.dart';
import '../../themes/colors.dart';
import '../../themes/distanceAndSize.dart';
import '../../themes/textStyle.dart';
import '../cardWidgets/cardContainer/cardBuilder/cardBuilder.dart';
import '../cardWidgets/cardContainer/cardContainer.dart';
import '../waitingIndicatorBuilder.dart';



Future<dynamic> bottomSheet(String seriesName,int seriesId)async{
   HomeController homeController = Get.find<HomeController>();
   int c = await homeController.getPartCount(seriesId);
   if(c > 1){
  return   Get.bottomSheet(
     persistent: true,
    isDismissible: false,
    Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        decoration: const BoxDecoration(
          borderRadius: DistanceAndSize.bottomSheetBorderRadius,
          color:AppColors.edgesColor,
        ),
        padding:const EdgeInsets.symmetric(horizontal: DistanceAndSize.bottomSheetPadding),
        height: DistanceAndSize.bottomSheetHeight,
        width:double.infinity,
        child: FutureBuilder(
            future:homeController.getPartsOfSeries(seriesId),
          builder:(context,AsyncSnapshot snapshot) {
            if (!snapshot.hasData) {
              return const WaitingIndicatorBuilder();
                  }
            List<PartsModel> parts = snapshot.data;
            return
              CardContainer(height: DistanceAndSize.cadPartContainerHeight,
                startMargin: DistanceAndSize.zeroValue,
                topPadding: DistanceAndSize.cardPartTopPadding,
                child:  GlowingOverscrollIndicator(
                  axisDirection: AxisDirection.left,
                  color:AppColors.selectedPageIconColor ,
                  child: ListView.separated(
                    scrollDirection:Axis.horizontal,
                      itemBuilder: (context, index) => CardBuilder(part: parts[index],
                          seriesName: seriesName,
                          width: DistanceAndSize.cardPartImageWidth,
                          height: DistanceAndSize.cardPartImageHeight,
                          family: AppTextStyle.appFamily),
                      separatorBuilder:(context, index) => const SizedBox(width: DistanceAndSize.distanceBetweenCards,),
                      itemCount:parts.length,
                  ),
                ),);


          }

      )

        // HorizontalCardBuilder(parts: snapshot.data,
        // seriesName: seriesName,
        // height: DistanceAndSize.cardPartImageHeight,
        // fontFamily: AppTextStyle.appFamily,)
      //   GlowingOverscrollIndicator(
      //   axisDirection: AxisDirection.left,
      //   color:AppColors.selectedPageIconColor ,
      //   child: ListView.separated(
      //       itemBuilder: (context, index) => CardBuilder(part: parts![index],
      //           seriesName: seriesName,
      //           width: DistanceAndSize.cardPartImageWidth,
      //           height: height,
      //           family: fontFamily),
      //       separatorBuilder:(context, index) => const SizedBox(width: DistanceAndSize.distanceBetweenCards,),
      //       itemCount:snapshot.data.l
      //   ),
      // ),
      // // shape: RoundedRectangleBorder(
      // //   borderRadius: BorderRadius.all(
      // //     Radius.circular(30),
      // //
      // //   )
      // )
      ),
    ),
  );
   }
   var p =await homeController.getPartsOfSeries(seriesId);
   return Get.to(()=> PlayList(seriesName: seriesName, part: p[0]),binding: PlayListBinding());


}