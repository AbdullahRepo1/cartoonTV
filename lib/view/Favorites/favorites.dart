
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/homeController.dart';
import '../Home/searchAndCategory/cardViews.dart';
import '../Home/waitingIndicatorBuilder.dart';
class FavoritesPage extends StatelessWidget {
  HomeController homeController=Get.find();
  FavoritesPage({super.key});
  @override
  Widget build(BuildContext context) {
    homeController.getLikedIndex();
    return GetBuilder<HomeController>(
            builder:(HomeController controller){
          if(!homeController.likedState.value){
            return const WaitingIndicatorBuilder();
          }

          return CardView(specialState:homeController.getLikedIndex());
        }
    );
  }
}
