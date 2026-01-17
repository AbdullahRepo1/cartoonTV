
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import '../api/playListApi.dart';
import '../model/playList.dart';
import 'dart:convert';
import '../view/themes/appNamed.dart';
import '../view/themes/distanceAndSize.dart';


class PlayListController extends GetxController{
  RxBool playListState = false.obs;
  RxBool connectionStateError=false.obs;
  RxBool othersStateError=false.obs;
  RxBool isRemainData = false.obs;
  RxInt length =0.obs;
  ApiPlayList api = ApiPlayList();
  late List<Object> playlist;
  List<String> token=List.empty(growable: true);
  ScrollController scrollController = ScrollController();
  int itemCount=0;
  BannerAd? inlineAdaptiveAd;
  RxBool isLoaded = false.obs;
  AdSize? sizeOfAd;
  Rx getNextItemsFailed = false.obs;


  @override
  void onInit() {
    super.onInit();
    AdSize adSize = AdSize.getPortraitInlineAdaptiveBannerAdSize(DistanceAndSize.deviceWidth.toInt());
    loadAd(adSize);
  }

  void getPlayList(String url,int maxResult)async{
    List<PlayListModel> mainData;
    try{
      mainData = miningData(await api.getPlayList(url));
      playlist=List.from(mainData);
      // playlist!.insert(getAdPosition(playlist!.length),inlineAdaptiveAd!);
      length.value = playlist.length;
      playListState.value = true;
    }on ClientException{
      playListState.value = true;
      connectionStateError.value=true;
    }
    catch(error){
      playListState.value=true;
      othersStateError.value=true;
    }
//    update();

  }

  List<PlayListModel> miningData(http.Response response){
    Map<String,dynamic> data = jsonDecode(response.body);
    int temp =data['pageInfo']['resultsPerPage'];
    itemCount = itemCount + temp;
    if( itemCount < data['pageInfo']['totalResults'] ){
      isRemainData.value = true;
      scrollController.addListener(() {
        if(scrollController.position.maxScrollExtent == scrollController.offset){
          getNextItems(url: data['items'][0]['snippet']['playlistId'],currentToken:data['nextPageToken'] );
        }
      });
    }else{
      isRemainData.value = false;

    }
    List<dynamic> data1 = data['items'];
    return data1.map((e) => PlayListModel.fromJson(e)).toList();

  }

  void getNextItems({required String url,String? currentToken})async{
    if(!token.contains(currentToken) && currentToken != null){
      token.add(currentToken);
      try{
        List<PlayListModel> mainData = miningData(await api.getNextPage(pageToken:currentToken, url: url));
        playlist.addAll(mainData);
        length.value=playlist.length;
      }catch(err){
        getNextItemsFailed.value=true;
      }
      AdSize adSize = AdSize.getPortraitInlineAdaptiveBannerAdSize(DistanceAndSize.deviceWidth.toInt());
      loadAd(adSize,50 * token.length);

    }

    return ;
  }

  void loadAd(AdSize adSize,[int page=0])async{
    // await inlineAdaptiveAd?.dispose();
    isLoaded.value=false;
    inlineAdaptiveAd =BannerAd(
      size:adSize,
      adUnitId:AppNamed.bannerAdUnit,
      listener:BannerAdListener(
        onAdLoaded: (ad) async{
          BannerAd bannerAd = (ad as BannerAd);
          AdSize? size = await bannerAd.getPlatformAdSize();
          if(size == null) {
            return ;
          }
          sizeOfAd = size;
          // inlineAdaptiveAd = bannerAd;
          isLoaded.value=true;
          if(playlist.length > page){
            playlist.insert(getAdPosition(playlist.length,page),bannerAd) ;
            length.value+=1;
          }else{
            playlist.add(bannerAd);
            length.value+=1;
          }
          update();
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
        },
      ),
      request: const AdRequest(),
    )..load();
    //await inlineAdaptiveAd?.load();
  }
  int getAdPosition(int max,[int min=1]){

    return (min + Random().nextInt(max - min));
  }


  @override
  void onClose() {
    super.dispose();
    inlineAdaptiveAd?.dispose();
//
  }

}