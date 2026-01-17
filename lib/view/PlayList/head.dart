
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../themes/appIcons.dart';
import '../themes/colors.dart';
import '../themes/textStyle.dart';
class HeadBar extends StatelessWidget {
  final String title;
  final double height;
   Widget? child;
   HeadBar({super.key, required this.title,required this.height, this.child,});
//PlayListController playListController = Get.find<PlayListController>();
  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      shape: const ContinuousRectangleBorder(
        borderRadius: BorderRadius.only(bottomRight:  Radius.circular(50),bottomLeft:  Radius.circular(50),topLeft:Radius.circular(0),topRight: Radius.circular(0))
        ),
      backgroundColor:AppColors.edgesColor,
      pinned: true,
      expandedHeight: height,
      automaticallyImplyLeading: false,
     leadingWidth: 40,
     leading:AppIcons.backAction,
      flexibleSpace: FlexibleSpaceBar(
        // centerTitle: true,
        title: Text(title,
            style: const TextStyle(
              fontSize:AppTextStyle.playlistFontSize,
              fontFamily: AppTextStyle.appFamily,
              color: AppColors.textAndIconColor,
            ),
            ),

        background:(child ?? Container()) ,
      ),
    );
  }
}
