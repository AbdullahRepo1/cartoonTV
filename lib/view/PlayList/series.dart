
import 'package:cartoon_tv/view/imageViewer/errorEffect.dart';
import 'package:cartoon_tv/view/imageViewer/shimmerEffect.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/homeController.dart';
import '../../model/watched.dart';
import '../themes/appIcons.dart';
import '../themes/colors.dart';
import '../themes/distanceAndSize.dart';
import '../videoPlayer/player.dart';


class SeriesBuilder extends StatelessWidget {
  final String videoId;
  final String imgUrl;
  final String name;
    bool color;
    HomeController homeController = Get.find<HomeController>();
    SeriesBuilder ({super.key,required this.videoId,required this.imgUrl,required this.name,required this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        homeController.createWatch(WatchedModel(name: name, video_url: videoId, image_url: imgUrl));
        Get.to(()=>PlayVideo(videoId: videoId,name:name,url: imgUrl,));
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          border: Border.all(
          ),
          gradient:AppColors.backSeriesOfWatched,
          borderRadius:DistanceAndSize.seriesRadius,
        ),
        height:DistanceAndSize.seriesHeight,
        width:double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
          ClipRRect(
            borderRadius: DistanceAndSize.imageSeriesRadius,
            child: Image.network(
            imgUrl,
            width: DistanceAndSize.seriesImageWidth,
            height: DistanceAndSize.seriesHeight,
            fit: BoxFit.fill,
            frameBuilder: (_, image, loadingBuilder, __) {
              if (loadingBuilder == null) {
                return  SizedBox(
                  width: DistanceAndSize.seriesImageWidth,
                  height:DistanceAndSize.seriesHeight,
                  child: ShimmerEffect(event: (){}),
                );
              }
              return SizedBox(
                  child: image,
              );
            },
             errorBuilder: (context, error, stackTrace) {
               return SizedBox(
                 height: DistanceAndSize.seriesHeight,
                 width: DistanceAndSize.seriesImageWidth,
                 child: ErrorImage(event: (){}),
               );
             },
            ),
          ),

            // Container(
            //   width: DistanceAndSize.seriesImageWidth,
            //   decoration: BoxDecoration(
            //     color: Colors.grey,
            //       image: DecorationImage(
            //         image: NetworkImage(
            //           imgUrl,
            //         ),
            //         fit: BoxFit.fill,
            //         onError: (exception, stackTrace) => const Icon(Icons.image,color: AppColors.edgesColor,size: 80,),
            //       ),
            //       borderRadius: DistanceAndSize.imageSeriesRadius
            //   ),
            // ),
            Expanded(
              child:CustomScrollView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  fillOverscroll: false,
                  child: Center(
                    child: Text(
                      name
                    ),
                  ),
                )
              ],
            ),
            ),

            GetBuilder(
              init: HomeController(),
               builder: (controller) => IconButton(onPressed: (){
                 controller.createWatch(WatchedModel(name: name, video_url: videoId, image_url: imgUrl));
                 Get.to(()=>PlayVideo(videoId: videoId,name:name,url: imgUrl,),);
              },
                  icon:const CircleAvatar(
                      radius: 25.0,
                    backgroundColor: Colors.purple,
                      child: Icon(AppIcons.playIcon,size: 50,color:AppColors.textAndIconColor,),
                  ),

               ),
            )
          ],
        ),
      ),
    );
  }

}

// import 'package:flutter/cupertino.dart';
//
// class SearchHeader extends StatelessWidget {
//   const SearchHeader({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return PreferredSize(preferredSize:Size.fromHeight(200), child: Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.only(bottomLeft: Radius.circular(100),bottomRight: Radius.circular(100)),
//       ),
//     ));
//   }
// }
