
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../controller/homeController.dart';
import '../../../../themes/appIcons.dart';
import '../../../../themes/colors.dart';
import '../../../../themes/distanceAndSize.dart';
import '../../../../themes/textStyle.dart';
import '../../../searchAndCategory/cardViews.dart';
import '../../../searchAndCategory/category.dart';

class CategoryBuilder extends StatelessWidget {
  int categoryIndex;
  HomeController homeController = Get.find<HomeController>();
  CategoryBuilder({super.key,required this.categoryIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: DistanceAndSize.categoryBuilderWidth,
      margin:const EdgeInsets.only(top: 5,bottom: 5),
      child: ListTile(
        leading:const Icon(
          AppIcons.categoryIcon,
          color: AppColors.selectedPageIconColor,
        ),
        titleAlignment:ListTileTitleAlignment.center ,
        title:Text(homeController.categories![categoryIndex].name,
          style: const TextStyle(
            color: AppColors.selectedPageIconColor,
            fontSize: AppTextStyle.categoryFontSize,
            fontFamily:AppTextStyle.appFamily,
            fontWeight: FontWeight.bold,
          ),
        ),
         onTap: (){
           Get.to(
               SearchAndCategories(
                 name:homeController.categories![categoryIndex].name,
                 height: 60,
                 child: CardView(
                   seriesIndex: categoryIndex,
                 ),
               ),
           );
        },

      ),
    );
  }
}
