import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:sqflite/sqflite.dart';
import '../db/dbhelper.dart';
import '../db/dboperations.dart';
import '../model/Series.dart';
import '../model/category.dart';
import '../model/parts.dart';
import '../model/watched.dart';
import '../view/themes/appNamed.dart';
class HomeController extends GetxController {
  ConnectivityResult connectivityResultState =ConnectivityResult.none;

  DbHelper? _dbHelper;
  Database? _db;
  DbOperations? _dbOperations;
  List<CategoryModel>? categories;
  List<PartsModel>? carouselData;
  List<WatchedModel>? watched;
  List<RxList<SeriesModel>> series = List.empty(growable: true);
  RxBool homeStatus=false.obs;
  RxBool likedState=true.obs;
  RxBool watchedState=false.obs;
  RxBool searchStartState = true.obs;
  RxBool isChangeTextOfSearchState = false.obs;
  int? cateLength;
  RxBool isLoaded = false.obs;
  AdSize? sizeOfAd;
  RxInt carouselIndex = 0.obs;
  RxBool searchStatus=false.obs;
  FocusNode? focusNode;
  RxInt selectedPage=0.obs;
  RxBool isPinned=false.obs;
  RxBool searchState=false.obs;
  late List<List<int>> searchResult;
  List<RxBool> seriesScrollStatus =List.empty(growable: true);


  List<ScrollController> seriesScrollController =List.empty(growable: true);

  List<Map<String,int>> pages = List.empty(growable: true);
  void select(int selectedPage) {
    this.selectedPage.value = selectedPage;
    if (this.selectedPage.value != 0) {
      isPinned.value = true;
    } else {
      isPinned.value =false;
    }
    // update();
  }



  // ChildBackButtonDispatcher backButtonDispatcher=ChildBackButtonDispatcher(parent);
  //


  @override
  void onInit() async {
    super.onInit();
    _dbHelper = DbHelper();
    _db = await _dbHelper!.createDatabase();
    _dbOperations = DbOperations();
    categories = await getCategoriesData();
    // List<int?> categoriesId = categories!.map((CategoryModel category){
    //   return category.id;
    // }).toList();
    categories!.shuffle();
    cateLength = categories!.length;
    List<int> categoriesId = categories!.map((CategoryModel e) => e.id!).toList();
    series=await _dbOperations!.getSeries(_db!, categoriesId);
    series.map((cateSeries) => cateSeries.shuffle());
    carouselData = await getCarouselData();
    carouselData!.shuffle();
    homeStatus.value=true;
    // update();
    searchResult=[[0,0]];

     // seriesScrollStatus.value = false;
  }

  void checkConnectionState()async{
    final Connectivity  connectivity = Connectivity();
    List<ConnectivityResult> connectivityResult =await connectivity.checkConnectivity() ;
    connectivityResultState = connectivityResult.last;
    if( connectivityResultState != ConnectivityResult.none) {
      update();
      loadAd();
    }
    return ;
  }

  Future<bool> getConnectionState()async{
    final Connectivity  connectivity = Connectivity();
    List<ConnectivityResult> connectivityResult =await connectivity.checkConnectivity();
    connectivityResultState = connectivityResult.last;
    if( connectivityResultState != ConnectivityResult.none || connectivityResultState !=ConnectivityResult.bluetooth) {
      return true;
    }
    return false;
  }

  void changeLikedState(){
    likedState.value=true;
    // update();
  }

  List<List<int>>  getLikedIndex(){
    List<List<int>>  indexes =[List.empty(growable: true)];
    for(int i = 0 ; i < cateLength! ; i++){
      for(int j =0 ; j < series![i].length ; j++){
        if(series![i][j].is_favorite.value){
          indexes.add([i,j]);
        }else{
          continue;
        }
      }
    }

    return indexes;
  }

  //
  //
  //
  void getResultOfSearchIndex(String text){
    searchResult.clear();
    searchResult=[[0,0]];
    for(int i = 0 ; i < cateLength! ; i++){
      for(int j = 0 ;j < series![i].length ; j++){
        if( series![i][j].name.contains(text)){
          searchResult.add([i,j]);
        }
        continue ;
      }
    }
    searchStartState.value=true;
    isChangeTextOfSearchState.value=true;

  }


  void noSearch(){
    searchStartState.value=false;
    isChangeTextOfSearchState.value=false;
    // update();
  }
  void textChange(){
    isChangeTextOfSearchState.value=false;
    searchChange();
  }

  void searchChange(){
    isChangeTextOfSearchState.value=true;
  }


  //
  //
  void upLoadWatched()async{
    watched = await _dbOperations!.getWatched(_db!);
    watchedState.value=true;
  }
  void changeWatchedState(){
    watchedState.value=false;
    upLoadWatched();
  }
  void createWatch(WatchedModel watchedData)async{
    await _dbOperations!.setWatched(_db!,watchedData);
    changeWatchedState();
  }
//


//
  Future<List<PartsModel>> getPartsOfSeries(int seriesId){
    return _dbOperations!.getPartsOfSeries(_db!, seriesId);
  }

//
  Future<int> assignToLike(List<int> aSeriesIndex){
    series![aSeriesIndex[0]][aSeriesIndex[1]].is_favorite.value = series![aSeriesIndex[0]][aSeriesIndex[1]].is_favorite.value == true ? false:true ;
    likedState.value=false;
    changeLikedState();
    return _dbOperations!.setLike(_db!, series![aSeriesIndex[0]][aSeriesIndex[1]]);
  }

//
  Future<List<PartsModel>> getCarouselData(){
    return _dbOperations!.getCarouselData(_db!);
  }
//
  Future<List<CategoryModel>> getCategoriesData(){
    return _dbOperations!.getCategory(_db!);
  }
//

  Future<int> getPartCount(int seriesId){
    return _dbOperations!.getPartCount(_db!, seriesId);
  }


  void deleteWatched(int watchedId)async{
    await _dbOperations!.deleteWatched(_db!, watchedId);
    changeWatchedState();
    loadAd();

  }
  void deleteAlleWatched()async{
    await _dbOperations!.deleteAllWatched(_db!);
    changeWatchedState();
    loadAd();
  }



  void updateCarouselIndex(int index){
    carouselIndex.value=index;
  }



  void changeSearchStatus(){
    searchState.value=true;

  }

  /// Loads an interstitial ad.
  void loadAd() {
    InterstitialAd.load(
        adUnitId:AppNamed.interstitialAdUnit,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          // Called when an ad is successfully received.
          onAdLoaded: (ad) {
            ad.fullScreenContentCallback = FullScreenContentCallback(
              // Called when the ad showed the full screen content.
                onAdShowedFullScreenContent: (ad) {},
                // Called when an impression occurs on the ad.
                onAdImpression: (ad) {},
                // Called when the ad failed to show full screen content.
                onAdFailedToShowFullScreenContent: (ad, err) {
                  // Dispose the ad here to free resources.
                  ad.dispose();
                },
                // Called when the ad dismissed full screen content.
                onAdDismissedFullScreenContent: (ad) {
                  // Dispose the ad here to free resources.
                  ad.dispose();
                },
                // Called when a click is recorded for an ad.
                onAdClicked: (ad) {});

            debugPrint('$ad loaded.---<<<<<<<<<<--<<>');
            // Keep a reference to the ad so you can show it later.
            // _interstitialAd = ad;
            ad.show();
          },
          // Called when an ad request failed.
          onAdFailedToLoad: (LoadAdError error) {
            debugPrint('InterstitialAd failed to load: $error');
          },
        ));
  }


}