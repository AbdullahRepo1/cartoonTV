import 'package:flutter/material.dart' show BuildContext, Column, Curves, Icon, StatelessWidget, Text, Widget;
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:get/get.dart';
import '../../controller/homeController.dart';
import '../themes/appIcons.dart';
import '../themes/colors.dart';
import '../themes/distanceAndSize.dart';
class BottomNavigationBuilder extends StatelessWidget {
  BottomNavigationBuilder({super.key});
  HomeController homeController =Get.find<HomeController>();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder:(homeController) {
       return  CurvedNavigationBar(
              height: DistanceAndSize.curvedBottomNavigationHeight,
            backgroundColor: AppColors.edgesColor,
            animationCurve: Curves.bounceOut,
            color: AppColors.edgesColor,
            buttonBackgroundColor: AppColors.burgundyColor,
            animationDuration: const Duration(milliseconds: 300),
            onTap: (index)  {
              homeController.select(index);
            },
            items: const [
              Column(
                children: [
                  Icon(
                    AppIcons.homeIcons,
                    color: AppColors.textAndIconColor,
                  ),
                  Text("الرئيسيه"),
                ],
              ),
              Column(
                children: [
                  Icon(
                    AppIcons.favoriteIcon,
                    color: AppColors.textAndIconColor,
                  ),
                  Text("المفضله"),
                ],
              ),
              Column(
                children: [
                  Icon(
                    AppIcons.watchedIcon,
                    color: AppColors.textAndIconColor,
                  ),
                  Text("المشاهدات"),
                ],
              ),
            ]
        );
      }
    );
  }
}

