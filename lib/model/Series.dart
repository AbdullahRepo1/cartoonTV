import 'package:get/get.dart';

class SeriesModel{
  int? id;
  String name;
  String url_image;
  RxBool is_favorite;
  int fk_series_category;

  SeriesModel(dynamic data):
  id=data['id'],
  name=data['name'],
  url_image=data['url_image'],
  is_favorite = data['is_favorite'] == 1 ? true.obs : false.obs,
  fk_series_category=data['fk_series_category'];

  SeriesModel.fromMap(Map<String,dynamic> data):
        id=data['id'] ?? 0,
        name=data['name'],
        url_image=data['url_image'],
        is_favorite =  (data['is_favorite'] == 1)? true.obs : false.obs,
        fk_series_category=data['fk_series_category'];


  Map<String,dynamic> toMap()=>{'name':name,'url_image':url_image,'is_favorite':(is_favorite == true  )? 1 : 0,'fk_series_category':fk_series_category};

}