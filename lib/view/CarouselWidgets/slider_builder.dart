import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../binding/playlistBinding.dart';
import '../../model/parts.dart';
import '../PlayList/playList.dart';
import '../imageViewer/imageViewer.dart';
import '../themes/colors.dart';
import '../themes/distanceAndSize.dart';
import '../themes/textStyle.dart';

class SliderBuilder extends StatelessWidget {
  PartsModel sliderData;
    SliderBuilder({super.key,required this.sliderData});
  @override
  Widget build(BuildContext context) {
    // print(ImageDe)
    return Stack(
      children: [
       ImageViewer(urlImg: sliderData.url_img, width: DistanceAndSize.carouselWidth.toDouble(), height:DistanceAndSize.carouselHeight.toDouble(),event:routeOfSlider,),

        Positioned(
          bottom: 0,
          left: MediaQuery.of(context).size.width/2-sliderData.part.length*7,
          child:Text(sliderData.part,
            style:const TextStyle(
              color:AppColors.edgesColor,
              fontSize: AppTextStyle.carouselTextSize,
              fontFamily: AppTextStyle.appFamily,
              fontWeight: FontWeight.bold,
          ),
          ),
        )
      ],
    );
  }

  void routeOfSlider(){
    Get.to(()=>PlayList(seriesName: sliderData.part, part: sliderData),binding: PlayListBinding());
  }
}





