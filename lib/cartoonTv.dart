import 'package:cartoon_tv/view/BottomCurvedNavigation/bottomNavigation_builder.dart' show BottomNavigationBuilder;
import 'package:cartoon_tv/view/Favorites/favorites.dart';
import 'package:cartoon_tv/view/Home/home.dart';
import 'package:cartoon_tv/view/Search/serach.dart';
import 'package:cartoon_tv/view/appBar/appBar.dart';
import 'package:cartoon_tv/view/themes/appIcons.dart';
import 'package:cartoon_tv/view/themes/appNamed.dart';
import 'package:cartoon_tv/view/themes/background.dart';
import 'package:cartoon_tv/view/themes/colors.dart';
import 'package:cartoon_tv/view/themes/distanceAndSize.dart';
import 'package:cartoon_tv/view/videoPlayer/errorButtonAction.dart';
import 'package:cartoon_tv/view/videoPlayer/loadingVideo.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'Watched/watched.dart';
import 'controller/homeController.dart';


class CartoonTv extends StatelessWidget {

  HomeController homeController = Get.put(HomeController());
  List<Widget> viewedPage =
  [
    HomePage(),
    FavoritesPage(),
    WatchedPage(),
    Search(),
  ];
    CartoonTv({super.key});

  @override
  Widget build(BuildContext context) {
    homeController.checkConnectionState();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: GetBuilder<HomeController>(
        builder:  (HomeController homeController) {
          if(ConnectivityResult.none == homeController.connectivityResultState || ConnectivityResult.bluetooth == homeController.connectivityResultState){
            // var brightness = SchedulerBinding.instance.platformDispatcher.platformBrightness;
            // bool isDarkMode = brightness == Brightness.dark;
            return Scaffold(
              backgroundColor:const Color(0xFF1E1E2C),
              body: Center(
                child: LoadingVideoAndError(
                  textData: AppNamed.connectError,
                  color: AppColors.error,
                  isVisible: true,
                  detailMessage: AppNamed.connectDetailError,
                  event: ErrorButtonAction(placeHolder: AppNamed.retry,action: (){
                    homeController.checkConnectionState();

                  },),
                  child: const Icon(AppIcons.noConnection,
                    size: DistanceAndSize.errorIconSize,
                    color: AppColors.error,
                  ),),
              ),
            );
          }
          //
          // homeController.initialInlineAdaptiveAd();
          DistanceAndSize.setDeviceWidth(Get.width);
          return Scaffold(
            body: Background(
              child: GlowingOverscrollIndicator(
                axisDirection:AxisDirection.down,
                color:Colors.red,
                child: NestedScrollView(
                  //floatHeaderSlivers: true,
                  headerSliverBuilder: (context, innerBoxIsScrolled) {
                    return
                      <Widget>[
                        AppBarBuilder(),
                      ];
                  },
                  body:Obx(
                        () {
                      return viewedPage.elementAt(homeController.selectedPage.value);
                    },
                  ),
                ),
              ),
            ),
            bottomNavigationBar:Obx(
                  () {
                if(!homeController.searchState.value){
                  return BottomNavigationBuilder();
                }else{
                  return Container(
                    height: 0,
                  );
                }
              },
            ),

          );
        },

      ),
    );
  }
}


//
//
// // NestedScrollView(
// // floatHeaderSlivers: true,
// // headerSliverBuilder: (context, innerBoxIsScrolled) {
// // return
// // <Widget>[
// // AppBarBuilder(),
// // ];
// // },
// // body:Background(
// // child:GetBuilder<BottomNavigationController>(
// // init: BottomNavigationController(),// initialize is done by ButtonNavigationBar
// // builder:(controller)
// // {
// // return
// // viewedPage.elementAt(controller.selectedPage.value);
// // }),
// // )
// // ),