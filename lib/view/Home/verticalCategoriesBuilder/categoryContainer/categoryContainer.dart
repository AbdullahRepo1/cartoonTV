
import 'package:cartoon_tv/view/Home/waitingIndicatorBuilder.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controller/homeController.dart';
import '../../../themes/distanceAndSize.dart';
import '../../cardWidgets/cardContainer/cardContainer.dart';
import '../../cardWidgets/cardContainer/horizontalCardsBuilder/horizontalCardsBuilder.dart';
import 'categoryBuilder/categoryBuilder.dart';

class CategoryContainer extends StatelessWidget {
  HomeController homeController = Get.find<HomeController>();
  int categoryIndex;
 CategoryContainer({super.key,required this.categoryIndex});

  @override
  Widget build(BuildContext context) {
    return  Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CategoryBuilder(categoryIndex: categoryIndex,),
                CardContainer(height: DistanceAndSize.cardContainerHeight,
                  startMargin: DistanceAndSize.cardContainerRightPadding,
                  topPadding: DistanceAndSize.zeroValue,
                  child:HorizontalCardBuilder(seriesIndex:categoryIndex,
                    height: DistanceAndSize.cardImageHeight,
                    bottomMargin: DistanceAndSize.cardBottomMargin
                    ,)
                  ,),

              ],
            );


  }


}
