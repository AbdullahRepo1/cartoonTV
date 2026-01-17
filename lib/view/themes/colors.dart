import 'package:flutter/material.dart';
class AppColors{

  // App Bar and Bottom navigation Bar Color
    static const Color edgesColor = Colors.deepPurple;
    //Color.fromARGB(170, 128, 0, 32);
        //Colors.deepPurple;
  //Background Color
    static const Gradient backgroundColor =  LinearGradient(
      colors: [
        Color(0xff252c42),
        Colors.deepPurpleAccent,
      ],


  );
    static const Gradient backSeriesOfWatched =  LinearGradient(
        colors: [
          //252c42
          Colors.blueGrey,
          Colors.white,
        ]
    );
  //
     static const Color textAndIconColor =Colors.white;
  //
     static const Color selectedPageIconColor=Colors.black;
     //series Border Color
static const Color seriesBorderColor =Colors.black87;
//Sub Series Text Color
  static const Color subSeriesTextColor =Colors.grey;
  //Enable Indicator Color
  static const Color enableIndicatorColor =Colors.white;
//Disable Indicator Color and Video Loading Text
  static const Color disableImageIndicatorColor =Colors.grey;

  static const Color circularIndicatorColor =Colors.green;
  static const Color error =Colors.red;

  static const burgundyColor =Color.fromARGB(170, 128, 0, 32);
  // static const purpleColor =Color.fromARGB(255, 160, 32, 240);
  // static const darkGreyColor =Color.fromARGB(125, 90, 90, 90);
  // static const lightGreyColor =Color.fromARGB(125, 211, 211,211);
  //Series Number Color
  static const Color sNC = Colors.blue;
  //Series Status Color
  static const Color sSC = Colors.green;
  //Series Language Color
  static const Color sLC = Colors.yellow;
}