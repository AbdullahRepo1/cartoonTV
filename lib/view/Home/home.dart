
import 'package:cartoon_tv/view/Home/verticalCategoriesBuilder/verticalCategoriesBuilder.dart';
import 'package:cartoon_tv/view/Home/waitingIndicatorBuilder.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/homeController.dart';
import '../CarouselWidgets/carousel_builder.dart';
import '../themes/colors.dart';

class HomePage extends StatelessWidget {
  HomeController homeController = Get.find<HomeController>();
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
            () {
              if(!homeController.homeStatus.value){
                return const WaitingIndicatorBuilder();
              }
                 return GlowingOverscrollIndicator(
                   axisDirection:AxisDirection.down,
                   color: AppColors.selectedPageIconColor,
                   child: CustomScrollView(
                   // shrinkWrap: true,
                   // physics: const NeverScrollableScrollPhysics(),
                                     slivers: [
                    SliverToBoxAdapter(
                       child:CarouselBuilder(),
                    ),
                   VerticalCategories(),

                                     ],
                                 ),
                 );

              }
            );
  }
}

// Widget build(BuildContext context) {
//   return Column(
//     children: [
//       Container(
//         height: 390,
//         child: ListView.separated(
//             scrollDirection: Axis.vertical,
//             itemBuilder:(context,index)=> Container(
//               height: 150,
//               child:ListView.separated(
//                 separatorBuilder: (context,index)=>SizedBox(width: 5,),
//                 scrollDirection: Axis.horizontal,
//                 itemBuilder: (context,index)=>HomeBuilder(itemCard: items[index]),
//                 itemCount: items.length,
//               ) ,
//             ), separatorBuilder: (context,index)=>SizedBox(height: 7,), itemCount: 50),
//       )
//
//
//     ],
//   );
