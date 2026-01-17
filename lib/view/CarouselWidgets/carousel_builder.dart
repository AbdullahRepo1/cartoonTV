
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cartoon_tv/view/CarouselWidgets/slider_builder.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/homeController.dart';
import '../themes/appNamed.dart';
import '../themes/colors.dart';
import '../themes/distanceAndSize.dart';
import '../themes/textStyle.dart';


class CarouselBuilder extends StatelessWidget {
  HomeController homeController = Get.find();
   CarouselBuilder({super.key,});

  @override
  Widget build(BuildContext context) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(
            height: DistanceAndSize.carouselTopBottomSize,
          ),
          const Text(
            AppNamed.carouselText,
            style: TextStyle(
              color: AppColors.selectedPageIconColor,
              fontFamily: AppTextStyle.appFamily,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          CarouselSlider(
            items:homeController.carouselData!.map((e) {
              return SliderBuilder( sliderData: e,);
            }).toList(),
            options: CarouselOptions(
              onPageChanged: (index,_){

                homeController.updateCarouselIndex(index);

              },
              aspectRatio: 10/5,
              viewportFraction: 0.9,
              autoPlay: false,
            ),


          ),
          const SizedBox(
            height:20,
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: DistanceAndSize.carouselIndicatorHeight,
                height: DistanceAndSize.carouselIndicatorWidth,
                margin:const EdgeInsets.only(bottom: DistanceAndSize.carouselIndicatorBottomMargin),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount:homeController.carouselData!.length,
                  itemBuilder: (context,index)=>Obx(
                        ()=> Container(
                      margin: const EdgeInsets.only(left: DistanceAndSize.widthDistanceBetweenCarousel),
                      width:homeController.carouselIndex.value == index ?DistanceAndSize.enableIndicator:DistanceAndSize.disableIndicator,
                      decoration: BoxDecoration(
                        borderRadius:DistanceAndSize.indicatorRadius,
                        color:homeController.carouselIndex.value == index ?AppColors.enableIndicatorColor:AppColors.disableImageIndicatorColor,
                      ),
                    ),
                  ),
                ),

              ),

            ],
          ),
        ],
      )

      ;
  }
}
