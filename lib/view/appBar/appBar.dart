import 'package:cartoon_tv/view/themes/appIcons.dart';
import 'package:cartoon_tv/view/themes/distanceAndSize.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Align, Alignment, BorderRadius, BoxDecoration, BoxShape, BuildContext, Colors, Column, Container, EdgeInsets, Expanded, FontWeight, Icon, Icons, InputDecoration, OutlineInputBorder, Padding, Radius, Row, SizedBox, SliverAppBar, Stack, StatelessWidget, Text, TextDirection, TextFormField, TextStyle, Widget;
import 'package:get/get.dart';
import '../../controller/homeController.dart';
import '../themes/appNamed.dart';
import '../themes/colors.dart';
import '../themes/textStyle.dart';
class AppBarBuilder extends StatelessWidget {
  HomeController homeController = Get.find<HomeController>();
   AppBarBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SliverAppBar(
        toolbarHeight:(homeController.selectedPage.value == 0 || homeController.searchState.value)?DistanceAndSize.appBarHeightWithSearch:DistanceAndSize.appBarHeightWithoutSearch,
        actions: [
          Expanded(
            flex: 1,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 140,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(bottomLeft: Radius.elliptical(30.0,30.0),bottomRight: Radius.elliptical(30.0,30.0)),
                    color: AppColors.edgesColor
                  ),
                  child: Obx(
                     (){
                      if(homeController.searchState.value){
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height:60,
                              width: 40,
                              child: GestureDetector(
                                   onTap: () {
                                            homeController.searchState.value=false;
                                            homeController.select(0);
                                      },
                                child: AppIcons.backActionContainer,
                              ),
                            ),
                            const Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(left: 32.0),
                                child: Text(AppNamed.searchHeader,
                                  textAlign:TextAlign.center,
                                  style: TextStyle(
                                      fontFamily: AppTextStyle.appFamily,
                                      color: AppColors.textAndIconColor,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      }else{
                        return  const Padding(
                          padding: EdgeInsets.only(top: 20,bottom: 0,right: 5),
                          child:Align(
                            alignment: Alignment.bottomRight,
                            child: Column(
                              // mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(AppNamed.mainHeaderText,
                                  style: TextStyle(
                                      fontSize:AppTextStyle.categoryFontSize,
                                      fontFamily: AppTextStyle.appFamily,
                                      color: AppColors.textAndIconColor,
                                      fontWeight: FontWeight.w900
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                ),
                                Text(AppNamed.subHeaderText,
                                  style: TextStyle(
                                      fontSize:AppTextStyle.playlistFontSize,
                                      fontFamily: AppTextStyle.appFamily,
                                      color: AppColors.textAndIconColor,
                                      fontWeight: FontWeight.w200
                                  ),
                                ),


                              ],
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ),
               Obx(
                   () {
                     if(homeController.selectedPage.value == 0 || homeController.searchState.value){
                       return Align(
                         alignment: Alignment.bottomCenter,
                         child: Container(
                           margin: const EdgeInsets.symmetric(horizontal: 8),
                           decoration: const BoxDecoration(
                               shape: BoxShape.rectangle
                           ),
                           child: TextFormField(
                             autofocus: homeController.searchState.value,
                             onChanged: (String searchText) {
                               if( searchText.isNotEmpty){
                                 homeController.textChange();
                                homeController.getResultOfSearchIndex(searchText);
                               }else{
                                 homeController.noSearch();
                               }
                             },
                             onTap: (){
                               homeController.changeSearchStatus();
                               homeController.select(3);
                             },

                             decoration: InputDecoration(
                               prefixIcon: const Icon(Icons.image_search),
                               contentPadding: const EdgeInsets.all(10),
                               hintTextDirection: TextDirection.rtl,
                               hintText: AppNamed.searchText,
                               hintStyle: const TextStyle(
                                 color: AppColors.subSeriesTextColor,
                                 fontFamily: AppTextStyle.headerFamily,
                                 fontWeight: FontWeight.w900,
                               ),
                               filled: true,
                               fillColor: Colors.white,
                               border: OutlineInputBorder(
                                 borderRadius: BorderRadius.circular(12),
                               ),
                             ),
                           ),
                         ),
                       );
                     }else{
                       return Container();
                     }
                   },)
              ],
            ),
          )
        ],
        pinned:homeController.isPinned.value,
        //floating:false,
        //snap: false,
        // backgroundColor: Colors.red,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: AppColors.backgroundColor,
          ),
        ),
      );
    });
  }
}
// SliverAppBar(
// floating:true,
// snap: true,
// elevation: 5,
// title: const Text(AppNamed.headerText,
// style: TextStyle(
// fontFamily: AppTextStyle.headerFamily,
// color: Colors.white
// ),
// textDirection: TextDirection.rtl,),
// backgroundColor:AppColors.edgesColor,
// toolbarHeight: 70,
// leadingWidth: 70,
// leading:  Image.asset('assets/images/3.png',
// cacheHeight: 100,
// cacheWidth: 50,
// ),
// actions: [
// IconButton(
// onPressed: () {
// Get.to(()=>Search());
// },
// icon: const Icon(
// AppIcons.searchIcon,
// color: AppColors.textAndIconColor,
// ),
// ),
// ],
//
// ),
// ),
// )