
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/homeController.dart';
import '../Home/searchAndCategory/cardViews.dart';


class Search extends StatelessWidget {
 HomeController homeController = Get.find<HomeController>();
 Search({super.key});
  @override
  Widget build(BuildContext context) {
    return PopScope(
        onPopInvoked: (bool canBack){
          homeController.searchState.value=false;
          homeController.select(0);
        },
      canPop: false,
        child:Obx(

        (){
      if( homeController.isChangeTextOfSearchState.value) {
        return CardView(specialState: homeController.searchResult);
      }

      return CardView(seriesIndex: 0);

    }
    ),
    );

  }

}