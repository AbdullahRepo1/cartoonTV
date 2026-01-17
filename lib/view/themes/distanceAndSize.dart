
import 'package:flutter/material.dart';

class DistanceAndSize{
  //Card Container Height
 static const cardContainerHeight = 270.0;
 //CardPart Container Height
 static const cadPartContainerHeight=170.0;
//Card Container Padding
 static const cardContainerRightPadding=20.0;
//Distance Between Cards
 static const distanceBetweenCards = 20.0;
//Card Container Image Height
 static const cardImageHeight=220.0;
//Card Container Image Width
 static const cardImageWidth =160.0;
 //Card Bottom Margin
 static const cardBottomMargin =10.0;
 //CardPartImage Height
static const cardPartImageHeight =160.0;
static const cardPartTopPadding =14.0;
 //CardPartImage Width
 static const cardPartImageWidth =120.0;
 //Image and Image Container Radius
 static const cardImageRadius = BorderRadius.all(
       Radius.circular(20.0),
     );
 //BottomSheet
   //height
 static const bottomSheetHeight=215.0;
 //Bottom Sheet right and left padding
 static const bottomSheetPadding = 10.7;
 //Bottom Sheet Border Radius
 static const BorderRadius bottomSheetBorderRadius=BorderRadius.only(topRight: Radius.circular(20,),topLeft:Radius.circular(20), );
 //Favorite Button Right Position
 static const fromTop=0.0;
 //Favorite Button Left Position
 static const fromLeft=0.0;
 //Series Container Height
static const seriesHeight =100.0;
//Series Border Radius
  static const seriesRadius = BorderRadius.all(
    Radius.circular(30.0),
  );
//Series Image Radius
  static const imageSeriesRadius = BorderRadius.all(
    Radius.circular(15.0),
  );
//Image Series Container
static const seriesImageWidth =130.0;
//Category Container Width
static const categoryContainerWidth = 220.0;
static const categoryBuilderWidth = 250.0;
//Carousel Top And Bottom Size
static const carouselTopBottomSize = 40.0;
//Carousel Indicator Height
  static const carouselIndicatorHeight=180.0;
//Carousel Indicator Width
static const carouselIndicatorWidth=5.0;
//Distance Bottom of Carousel Indicator
  static const carouselIndicatorBottomMargin=10.0;
//Distance Between Indicators
  static const widthDistanceBetweenCarousel=4.0;
//Size of Enable Indicator
  static const enableIndicator=45.0;
//Size of Disable Indicator
  static const disableIndicator=12.0;
//Slider Border Radius

//Slider Top Margin
static const sliderTopMargin =20.0;
//Slider Right Margin
 static const sliderRightMargin =7.0;
//Slider Left Margin
  static const sliderLeftMargin =7.0;
  static const errorIconSize =120.0;
  static const zeroValue =0.0;
static double deviceWidth = 0.0;
static int crossCount = 0;
static int carouselHeight = 0;
static int carouselWidth = 0;
static const EdgeInsets backActionMargin =EdgeInsets.all(5);
static void setDeviceWidth(double width){
  deviceWidth = width;
  crossCount=width~/(cardImageWidth+20);
  carouselWidth = (width * 0.85).toInt();
  carouselHeight = ((width/10)*5).toInt();

}
  static const curvedBottomNavigationHeight =50.0;
  static const appBarHeightWithSearch =150.0;
  static const appBarHeightWithoutSearch =115.0;
  static final playlistSeriesStatusContainer = deviceWidth/3;
//Indicator Radius
static const indicatorRadius= BorderRadius.all(Radius.circular(50));
static const cardSliderMargin =  EdgeInsets.only(top: DistanceAndSize.sliderTopMargin, right: DistanceAndSize.sliderRightMargin,left: DistanceAndSize.sliderLeftMargin);
static const cardSeriesMargin =  EdgeInsets.only(bottom: cardBottomMargin,);
}



