import 'package:flutter/material.dart' show AxisDirection, BuildContext, GlowingOverscrollIndicator, GridView, SliverChildBuilderDelegate, SliverGridDelegateWithFixedCrossAxisCount, StatelessWidget, Widget;
import 'package:get/get.dart';
import '../../../controller/homeController.dart';
import '../../themes/colors.dart';
import '../../themes/distanceAndSize.dart';
import '../cardWidgets/cardContainer/cardBuilder/cardBuilder.dart';
import '../cardWidgets/cardContainer/cardContainer.dart';
class CardView extends StatelessWidget {
  int? seriesIndex;
  List<List<int>>? specialState;
  HomeController homeController = Get.find<HomeController>();
   CardView({super.key, this.seriesIndex,this.specialState});

  @override
  Widget build(BuildContext context) {
    return GlowingOverscrollIndicator(
      axisDirection: AxisDirection.down,
      color:AppColors.selectedPageIconColor,
      child: GridView.custom(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: DistanceAndSize.crossCount,
      // crossAxisSpacing: 2,
        //mainAxisSpacing: 0,
        childAspectRatio: 38/50,
      ),
        childrenDelegate:SliverChildBuilderDelegate(
              (context, index)  {
                if(seriesIndex != null){
                  return CardContainer(
                    height: DistanceAndSize.cardContainerHeight,
                    startMargin: DistanceAndSize.zeroValue,
                    topPadding: DistanceAndSize.cardPartTopPadding,
                    child: CardBuilder(
                      aSeriesIndex:[seriesIndex!,index],
                      width: DistanceAndSize.cardImageWidth,
                      height: DistanceAndSize.cardImageHeight,
                    ),
                  );
                }
                return CardContainer(
                  height: DistanceAndSize.cardContainerHeight,
                  startMargin: DistanceAndSize.zeroValue,
                  topPadding: 0,
                  child: CardBuilder(
                    aSeriesIndex:specialState![++index],
                    width: DistanceAndSize.cardImageWidth,
                    height: DistanceAndSize.cardImageHeight,
                  ),
                );
              },
          childCount: seriesIndex != null ? homeController.series![seriesIndex!].length : specialState!.length - 1 ,
        ),
      ),
    );
  }
}
