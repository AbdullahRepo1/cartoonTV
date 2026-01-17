
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controller/homeController.dart';
import 'categoryContainer/categoryContainer.dart';

class VerticalCategories extends StatelessWidget {
  HomeController homeController =Get.find<HomeController>();
   VerticalCategories({super.key,});
  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemBuilder: (context, index) => CategoryContainer(categoryIndex:index),
      itemCount:homeController.categories!.length,)
    ;
  }
}
// itemCount: categories1.length