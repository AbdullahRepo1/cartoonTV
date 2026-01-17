import 'package:cartoon_tv/view/themes/textStyle.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../themes/distanceAndSize.dart';

class SeriesStatus extends StatelessWidget {
  final Color color;
  final String text;
  const SeriesStatus({super.key,required this.color,required this.text});

  @override
  Widget build(BuildContext context) {
    return  Container(
      width: DistanceAndSize.playlistSeriesStatusContainer-20,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: DistanceAndSize.imageSeriesRadius,
        color: color,
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontFamily: AppTextStyle.appFamily,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
