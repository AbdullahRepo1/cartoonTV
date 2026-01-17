import 'package:cartoon_tv/view/PlayList/head.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../Home/waitingIndicatorBuilder.dart';
import '../themes/appIcons.dart';
import '../themes/appNamed.dart';
import '../themes/background.dart';
import '../themes/colors.dart';
import '../themes/distanceAndSize.dart';
import '../themes/textStyle.dart';
import 'errorButtonAction.dart';
import 'loadingVideo.dart';

class PlayVideo extends StatelessWidget {
  final String videoId;
  final String name;
  final String url;

  PlayVideo(
      {super.key, required this.videoId, required this.name, required this.url});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Background(
          child: CustomScrollView(
              slivers: [
                HeadBar(title: name, height: 50),
                SliverToBoxAdapter(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      YoutubePlayer(
                          controller: YoutubePlayerController(
                              initialVideoId: videoId,
                          ),

                        bottomActions: [
                          const SizedBox(width: 14.0),
                          CurrentPosition(),
                          const SizedBox(width: 8.0),
                          ProgressBar(isExpanded: true), // Use isExpanded: true for a full-width progress bar.
                          RemainingDuration(),
                          // Omit FullScreenButton() here
                        ],
                      ),
                    ],
                  ),
                ),
              ]
          ),
        ),

      ),
    );
  }
}