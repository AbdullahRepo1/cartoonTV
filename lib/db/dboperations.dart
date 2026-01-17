

import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import '../model/Series.dart';
import '../model/category.dart';
import '../model/parts.dart';
import '../model/watched.dart';

class DbOperations{
  //Instance of Class
  static final _instance =DbOperations._internal();
  //Internal Constructor
  DbOperations._internal();
  //Constructor for return Instance of class
  factory DbOperations(){
    return _instance;
  }

  // Get All Categories
  Future<List<CategoryModel>> getCategory(Database db)async
  {
    List<Map<String,dynamic>> data = await db.query('CATEGORY');
     return  data.map((data) => CategoryModel.fromMap(data)).toList();
  }




  //Get All Series of one category

Future<List<RxList<SeriesModel>>> getSeries(Database db,List<int> cate)async{
   int x=cate.length;
    List<List<Map<String,dynamic>>> data =  [(await db.query("SERIES",where: 'fk_series_category =? ',whereArgs:[cate[0]])).obs];
    for(int i=1;i<x;i++){
      data.add(await db.query("SERIES",where: 'fk_series_category =? ',whereArgs:[cate[i]]));
    }
return data.map((e) => e.map((e) => SeriesModel.fromMap(e)).toList().obs).toList();

}

  //Get Like Series
Future<List<SeriesModel>> getLikeSeries(Database db)async
 {
    List<Map<String,dynamic>> data = await db.query('SERIES',where: 'is_favorite=?',whereArgs: [1]);
    return data.map((data) => SeriesModel.fromMap(data) ).toList();
 }
 //Assign Like Series
  Future<int> setLike(Database db,SeriesModel series)
  {
    return db.update('SERIES', series.toMap(),where: 'id=?',whereArgs: [series.id]);
  }

 //Create Watched Video
Future<int> setWatched(Database db,WatchedModel watched)async {
 if ((await db.query('WATCHED',where: 'video_url=?',whereArgs: [watched.video_url])).isEmpty) {
    return db.insert("WATCHED", watched.toMap());
  }
  return 1;
}




 //Get Watched Video
 Future<List<WatchedModel>> getWatched(Database db)async
 {
   List<Map<String,dynamic>> data = await db.query("WATCHED",orderBy:'id DESC'  );
   return data.map((data) => WatchedModel.fromMap(data)).toList();
 }


 //Get partsOfSeries
Future<List<PartsModel>> getPartsOfSeries(Database db ,int seriesId)async
  {
   List<Map<String,dynamic>>  data = await db.query('PARTS',where: 'fk_parts_series=?',whereArgs: [seriesId]);
   return data.map((data) => PartsModel.fromMap(data)).toList();
  }

  Future<List<PartsModel>> getCarouselData(Database db )async
  {
    List<Map<String,dynamic>>  data = await db.query('PARTS',where: 'id < ?',whereArgs: [10]);
    return data.map((data) => PartsModel.fromMap(data)).toList();
  }
  Future<int> getPartCount(Database db,int seriesId)async{
  String s = (await db.rawQuery('SELECT COUNT(*) as COUNT FROM PARTS WHERE fk_parts_series == $seriesId')).first['COUNT'].toString();
  return int.parse(s);
}

Future<int> deleteWatched(Database db,int watchedId){

    return db.delete('WATCHED',where: 'id=?',whereArgs: [watchedId]);
}
  Future<int> deleteAllWatched(Database db){

    return db.delete('WATCHED');
  }

}