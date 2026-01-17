
import 'package:cartoon_tv/view/Home/waitingIndicatorBuilder.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../controller/homeController.dart';
import '../../../../../model/parts.dart';
import '../../../../themes/colors.dart';
import '../../../../themes/distanceAndSize.dart';
import '../cardBuilder/cardBuilder.dart';

class HorizontalCardBuilder extends StatelessWidget {
  HomeController homeController = Get.find<HomeController>();
  int? seriesIndex;
  List<PartsModel>? parts;
  String? seriesName;
  final double height;

  final double? bottomMargin;
  final String? fontFamily;

  HorizontalCardBuilder(
      {super.key, this.seriesIndex, this.parts, required this.height, this.bottomMargin, this.fontFamily, this.seriesName});

  @override
  Widget build(BuildContext context) {
    return GlowingOverscrollIndicator(
      axisDirection:AxisDirection.left,
      color:AppColors.selectedPageIconColor,
      showLeading: true,
      child:
         ListView.separated(
           shrinkWrap: true,
           padding: const EdgeInsets.only(left: 20,),
           separatorBuilder: (context, index) =>
           const SizedBox(width: DistanceAndSize.distanceBetweenCards,),
           scrollDirection: Axis.horizontal,
           itemBuilder: (context, index) {
               return CardBuilder(
                   aSeriesIndex:[seriesIndex!,index],
                   width: DistanceAndSize.cardImageWidth,
                   height: height,
                   family: fontFamily);
           },
           itemCount: homeController.series[seriesIndex!].length,
         ),
    );
  }

}
