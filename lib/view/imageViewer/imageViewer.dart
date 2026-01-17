
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cartoon_tv/view/imageViewer/shimmerEffect.dart';
import 'package:flutter/material.dart';
import '../themes/distanceAndSize.dart';
import 'errorEffect.dart';
class ImageViewer extends StatelessWidget {
  String urlImg ;
  double width;
  double height;
  EdgeInsets? margin;
  Function? event;

  ImageViewer ({super.key,required this.urlImg,required this.width,required this.height,this.margin, this.event});

  @override
  Widget build(BuildContext context) {

    return  Container(
      width:width,
      height: height,
      margin: margin ?? EdgeInsets.zero, // height:250,
      child: ClipRRect(
        borderRadius: DistanceAndSize.cardImageRadius,
        child: GestureDetector(
          child: Material(
            child:CachedNetworkImage(
              memCacheWidth: width.toInt(),
              memCacheHeight: height.toInt(),
              imageUrl:urlImg,
              fit: BoxFit.fill,
              // imageBuilder: (context, imageProvider) {
              //   return  Ink.image(
              //     image: imageProvider,
              //     fit: BoxFit.fill,
              //     child: InkWell(
              //       onTap: (){
              //
              //       },
              //     ),
              //   );
              // },
              placeholder: (context,url) => ShimmerEffect(event: event!),
              errorWidget: (context,string,ob) => ErrorImage(event: event!),
            ),
          ),
          onTap: (){
            event!();
          },
        ),
      ),
    );
  }
}
// Image.network(imageURL,fit: BoxFit.cover,
// loadingBuilder:(BuildContext context, Widget child,ImageChunkEvent loadingProgress) {
// if (loadingProgress == null) return child;
// return Center(
// child: CircularProgressIndicator(
// value: loadingProgress.expectedTotalBytes != null ?
// loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
//     : null,
// ),
// );
// },
// ),
/// This is Code
// CachedNetworkImage(
//             imageUrl:urlImg,
//             imageBuilder: (context, imageProvider) {
//               return  Ink.image(
//                   image: imageProvider,
//                   fit: BoxFit.fill,
//                   child: InkWell(
//                   onTap: (){
//                event!();
//               },
//     ),
//               );
//   },
//             placeholder: (context,url) => ShimmerEffect(event: event!),
//             errorWidget: (context,string,ob) => ShimmerEffect(event: event!,),
//           ),
/// New Method
// Image.network(
//   imgUrl,
//   height: 300,
//   fit: BoxFit.contain,
//   frameBuilder: (_, image, loadingBuilder, __) {
//     if (loadingBuilder == null) {
//       return const SizedBox(
//         height: 300,
//         child: Center(child: CircularProgressIndicator()),
//       );
//     }
//     return image;
//   },
//   loadingBuilder: (BuildContext context, Widget image, ImageChunkEvent? loadingProgress) {
//     if (loadingProgress == null) return image;
//     return SizedBox(
//       height: 300,
//       child: Center(
//         child: CircularProgressIndicator(
//             value: loadingProgress.expectedTotalBytes != null
//                 ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
//                 : null,
//         ),
//       ),
//     );
//   },
//   errorBuilder: (_, __, ___) => Image.asset(
//     AppImages.withoutPicture,
//     height: 300,
//     fit: BoxFit.fitHeight,
//   ),
// )
/// Other Method
//  FutureBuilder(
//     // Paste your image URL inside the htt.get method as a parameter
//     future: http.get(
//         "https://random.dog/3f62f2c1-e0cb-4077-8cd9-1ca76bfe98d5.jpg"),
//     builder: (BuildContext context, AsyncSnapshot<http.Response> snapshot) {
//       switch (snapshot.connectionState) {
//         case ConnectionState.none:
//           return Text('Press button to start.');
//         case ConnectionState.active:
//         case ConnectionState.waiting:
//           return CircularProgressIndicator();
//         case ConnectionState.done:
//           if (snapshot.hasError)
//             return Text('Error: ${snapshot.error}');
//           // when we get the data from the http call, we give the bodyBytes to Image.memory for showing the image
//           return Image.memory(snapshot.data.bodyBytes);
//       }
//       return null; // unreachable
//     },
//   );