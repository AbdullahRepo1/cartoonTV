
import 'package:cartoon_tv/view/PlayList/playlistStatusRow.dart';
import 'package:cartoon_tv/view/PlayList/series.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../controller/playListController.dart';
import '../../model/parts.dart';
import '../../model/playList.dart';
import '../Home/waitingIndicatorBuilder.dart';
import '../imageViewer/imageViewer.dart';
import '../themes/appIcons.dart';
import '../themes/appNamed.dart';
import '../themes/background.dart';
import '../themes/colors.dart';
import '../themes/distanceAndSize.dart';
import '../videoPlayer/errorButtonAction.dart';
import '../videoPlayer/loadingVideo.dart';
import 'head.dart';

class PlayList extends StatelessWidget {
  PlayListController playListController = Get.find<PlayListController>();
  final PartsModel  part ;
  final String seriesName;

  PlayList({super.key,required this.seriesName,required this.part});

  @override
  Widget build(BuildContext context) {
    playListController.getPlayList(part.url, part.numbers);
    return
      Directionality(
          textDirection: TextDirection.rtl,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: Background(
                child:  Obx(()
                    {
                      if (!playListController.playListState.value) {
                        return const WaitingIndicatorBuilder();
                      }
                      {
                        if (playListController.connectionStateError.value) {
                          return Center(
                            child: LoadingVideoAndError(
                              textData: AppNamed.connectError,
                              isVisible: true,
                              color: AppColors.error,
                              detailMessage: AppNamed.connectDetailError,
                              event: ErrorButtonAction(action: connectionErrorEvent,placeHolder: AppNamed.retry),
                              child: const Icon(AppIcons.noConnection, color: AppColors.error,
                                size: DistanceAndSize.errorIconSize,),),
                          );
                        }
                        if(playListController.othersStateError.value){
                          return Center(
                            child: LoadingVideoAndError(
                              textData: AppNamed.othersError,
                              isVisible: true,
                              color: AppColors.error,
                              detailMessage: AppNamed.loadPlayListErrorDetail,
                              event: ErrorButtonAction(action: othersErrorEvent,placeHolder: AppNamed.goBack),
                              child: const Icon(AppIcons.error, color: AppColors.error,
                                size: DistanceAndSize.errorIconSize,),
                            ),
                          );
                        }

                        return GlowingOverscrollIndicator(
                          axisDirection: AxisDirection.down,
                          color: AppColors.selectedPageIconColor,
                          child: CustomScrollView(
                            controller: playListController.scrollController,
                            slivers: <Widget>[
                              HeadBar(
                                title: seriesName,
                                height:DistanceAndSize.carouselHeight.toDouble(),
                                child: ImageViewer(urlImg: part.url_img, height: 250, event: () {}, width: DistanceAndSize.deviceWidth,),
                              ),

                              SliverToBoxAdapter(
                                child: Container(
                                  height: 50,
                                  margin: const EdgeInsets.symmetric(vertical:  5),
                                  child: const Row(
                                    children: [
                                      SeriesStatus(color:AppColors.sNC, text: '${AppNamed.seriesNumber}auto'),
                                      SeriesStatus(color: AppColors.sLC, text: 'مدبلج'),
                                      SeriesStatus(color: AppColors.sSC, text: '${AppNamed.seriesStatus}مكتمل')
                                    ],
                                  ),
                                ),
                              ),
                              SliverList.separated(
                                  separatorBuilder: (context,index)=>const SizedBox(height: 7,),
                                  itemCount: playListController.length.value,
                                  itemBuilder: (context, index) {
                                    if(playListController.playlist[index] is PlayListModel){
                                      PlayListModel d= playListController.playlist[index] as PlayListModel;
                                      return SeriesBuilder(
                                        imgUrl: d.img_url! ,
                                        videoId: d.video_url,
                                        name:d.title,
                                        color: true,
                                      );
                                    }
                                    else
                                    {
                                      // print(pla)

                                      return SizedBox(
                                        height: playListController.sizeOfAd!.height.toDouble(),
                                        width:playListController.sizeOfAd!.height.toDouble(),
                                        child: AdWidget(
                                          ad: playListController.inlineAdaptiveAd!,
                                          key: UniqueKey(),
                                        ),
                                      );

                                    }

                                    // return SizedBox(
                                    // height: 150,
                                    // child: AdWidget(ad: playListController.playlist![index] as BannerAd),
                                    // );

                                  }
                              ),
                              SliverToBoxAdapter(
                                  child: (!playListController.isRemainData.value)?
                                  const SizedBox(
                                    height: 30,
                                  ):!playListController.getNextItemsFailed.value?Container(
                                    margin: const EdgeInsets.symmetric(vertical: 15),
                                    child: const WaitingIndicatorBuilder(),
                                  ):Center(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          const Text(
                                            AppNamed.connectionDown,
                                            style: TextStyle(
                                                color: AppColors.error
                                            ),
                                          ),
                                          TextButton(
                                            onPressed:(){
                                              playListController.getNextItemsFailed.value=false;
                                              playListController.token.removeLast();
                                              playListController.update();
                                            },
                                            child:const Text(AppNamed.retry,
                                              style: TextStyle(
                                                  color: Colors.blueAccent
                                              ),
                                            ),
                                          ),


                                        ],
                                      ))
                              ),
                            ],
                          ),
                        );
                      }
                    }),
              ),
            ),

          )
      );
  }
  void connectionErrorEvent(){
    AdSize adSize = AdSize.getPortraitInlineAdaptiveBannerAdSize(DistanceAndSize.deviceWidth.toInt());
    playListController.loadAd(adSize);
    playListController.playListState.value = false;
    playListController.connectionStateError.value = false;
    playListController.update();
    playListController.getPlayList(part.url, part.numbers);
  }
  void othersErrorEvent(){
    Get.back(canPop: true);
  }
}


