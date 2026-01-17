
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../binding/playlistBinding.dart';
import '../../../../../controller/homeController.dart';
import '../../../../../model/parts.dart';
import '../../../../PlayList/playList.dart';
import '../../../../imageViewer/imageViewer.dart';
import '../../../../themes/appIcons.dart';
import '../../../../themes/appNamed.dart';
import '../../../../themes/colors.dart';
import '../../../../themes/distanceAndSize.dart';
import '../../../bottomSheets/bottomsheets.dart';
import '../../../verticalCategoriesBuilder/categoryContainer/likeButton/likeButton.dart';

class CardBuilder extends StatelessWidget {
  HomeController homeController = Get.find<HomeController>();
  String? seriesName;
  PartsModel? part;
 List<int>? aSeriesIndex ;
  double height;
  double width;
  // double? bottomMargin;
  String? family;
 CardBuilder({super.key, this.aSeriesIndex,this.part,required this.height ,required this.width, this.family,this.seriesName,});

  @override
  Widget build(BuildContext context) {
    return Column(
            children: [
              Stack(
                children: [
                  ImageViewer(urlImg: part == null ? homeController.series![aSeriesIndex![0]][aSeriesIndex![1]].url_image:part!.url_img, event:cardBuilderRoute,height: height,width:width,margin: aSeriesIndex != null?DistanceAndSize.cardSeriesMargin:null),

    Positioned(
      left:DistanceAndSize.fromLeft,
    top: DistanceAndSize.fromTop,
      child: (part == null ? LikeButtonBuilder(  aSeriesIndex: aSeriesIndex!,)
          :
      const Icon(AppIcons.explorerSeriesIcon,
        color: AppColors.circularIndicatorColor,
      )
      ),
    )
                ],
              ),
              Text(part == null ? homeController.series![aSeriesIndex![0]][aSeriesIndex![1]].name:  AppNamed.partNaming + part!.part ,
              style:  TextStyle(
                color: AppColors.textAndIconColor,
                fontSize: 15,
                fontFamily: family,
              ),)
            ],
      );



  }

  void cardBuilderRoute(){
    if(aSeriesIndex == null) {
      // Navigator.of(context).push(
      //     MaterialPageRoute(builder: (context)=>new PlayList(items: itemCard)
      //     ),
      //  );
      Get.back(canPop:  true);
      Get.to(()=>PlayList(seriesName: "${seriesName!} (${"${AppNamed.partNaming} ${part!.part}"})",part: part!,),binding: PlayListBinding(),);
    }else{
      bottomSheet( homeController.series![aSeriesIndex![0]][aSeriesIndex![1]].name, homeController.series![aSeriesIndex![0]][aSeriesIndex![1]].id!);
    }
  }
}
