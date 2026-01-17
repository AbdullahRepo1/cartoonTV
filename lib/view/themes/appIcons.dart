

import 'package:cartoon_tv/view/themes/distanceAndSize.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'colors.dart';
class AppIcons{
  // Search Button Icons

  static const playIcon=Icons.play_arrow_outlined ;
  //
  static const homeIcons = Icons.home;
  //
  static const  favoriteIcon= Icons.favorite_border;
  //
static const watchedIcon= Icons.tv;
//Category Icon
static const categoryIcon= Icons.arrow_forward_ios;
// static const back= Icons.arrow_back;
static const error= Icons.error;
static const noConnection= Icons.wifi_off;
static const explorerSeriesIcon=Icons.travel_explore_outlined;

static  final Widget backAction = GestureDetector(
  onTap: () {
    Get.back(canPop: true);
  },
  child:backActionContainer,
);
static const Widget back =  Icon(Icons.arrow_back_ios_new,
  color: AppColors.textAndIconColor,
);
static final Widget backActionContainer = Container(
  margin: DistanceAndSize.backActionMargin,
  decoration: BoxDecoration(
    border: Border.all(
      color: AppColors.textAndIconColor,
      width: 1,
    ),
    borderRadius: const BorderRadius.all(Radius.circular(10),),
  ),
  child: back,
);
}