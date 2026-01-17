 import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import "package:flutter/material.dart";
import 'app.dart';



void main()async {

  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations(
  [
    DeviceOrientation.portraitUp,
    //DeviceOrientation.portraitDown,
  ]
  );
  MobileAds.instance.initialize();
  runApp( const App());

}





