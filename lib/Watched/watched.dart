
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import '../controller/homeController.dart';
import '../view/Home/bottomSheets/bottomSheetConfirm.dart';
import '../view/Home/waitingIndicatorBuilder.dart';
import '../view/PlayList/series.dart';
import '../view/themes/appNamed.dart';
import '../view/themes/colors.dart';
import '../view/themes/distanceAndSize.dart';
import '../view/themes/textStyle.dart';

class WatchedPage extends StatelessWidget {
  HomeController homeController = Get.find();

  WatchedPage({super.key});


  @override
  Widget build(BuildContext context) {
    homeController.upLoadWatched();
    return Obx(() {
      if (!homeController.watchedState.value) {
        return const WaitingIndicatorBuilder();
      }
      return GlowingOverscrollIndicator(
        axisDirection: AxisDirection.down,
        color: AppColors.selectedPageIconColor,
        child: CustomScrollView(
          slivers: <Widget>[
            if(homeController.watched!.isNotEmpty)
              SliverToBoxAdapter(
                child: Container(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      confirmDeletion(
                          action: () {
                            homeController.deleteAlleWatched();
                            Get.back(canPop: true);
                          });
                    },
                    child: const Text(
                      AppNamed.deleteAll,
                      style: TextStyle(
                          color: AppColors.error,
                          fontWeight: FontWeight.bold,
                          fontFamily: AppTextStyle.appFamily
                      ),
                    ),
                  ),
                ),
              ),
            SliverList.separated(
              itemCount: homeController.watched!.length,
              itemBuilder: (BuildContext context, int index) {
                return Slidable(
                    startActionPane: ActionPane(
                      motion: const StretchMotion(),
                      children: [
                        SlidableAction(
                          onPressed: (c) {
                            homeController.deleteWatched(
                                homeController.watched![index].id ?? 0);
                          },
                          icon: Icons.delete,
                          backgroundColor: Colors.red,
                          borderRadius: DistanceAndSize.seriesRadius,
                          // padding: EdgeInsets.symmetric(vertical: 20),
                          spacing: 1,
                        )
                      ],
                    ),
                    child: SeriesBuilder(
                      videoId: homeController.watched![index].video_url,
                      imgUrl: homeController.watched![index].image_url,
                      name: homeController.watched![index].name,
                      color: false,
                    )
                );
              }, separatorBuilder: (BuildContext context, int index) {
              return const SizedBox(
                height: 5,
              );
            },

            ),
          ],
        ),
      );
    });
  }

}
