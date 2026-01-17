

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../model/Series.dart';
import '../model/parts.dart';


class DbHelper{
  static final DbHelper _instance =DbHelper._internal();
  factory DbHelper()=>_instance;
  DbHelper._internal();
  static  Database? _db;

Future<Database>  createDatabase() async{
    if (_db != null)
    {
      //return database if there is
      return _db!;
    }
    else
    {
      //define the path to database
      String path = join(await getDatabasesPath(),'cartoonTv.db');
     _db=await openDatabase(
         path,
         version: 1,
         onCreate: (Database db,int v)async{
           _initDatabase(db);
           await createData(db);
         }
     );
     return _db!;
    }

  }
  void _initDatabase(Database db)async{
    db.execute('''
                     CREATE TABLE 
                               "CATEGORY" (
                                  id integer primary key autoincrement,
                                  name varchar(100) NOT NULL
                                                               );
                       ''' ,

    );
    //Create playlist Table
    db.execute('''
            CREATE TABLE 
                         "SERIES" (
                              "id"	INTEGER,
                              "name"	VARCHAR(100),
                              "url_image"	VARCHAR(1000),
                              "is_favorite"	BOOLEAN,
                              "fk_series_category"	INTEGER NOT NULL,
                              PRIMARY KEY("id" AUTOINCREMENT),
                              FOREIGN KEY("fk_series_category") REFERENCES "CATEGORY" ("id")
                                   );
            ''',
    );
    //
    db.execute(""" 
             CREATE TABLE 
                          "PARTS" (
                                "id" INTEGER PRIMARY KEY AUTOINCREMENT ,
                                "url" VARCHAR(1000),
                                "url_img" VARCHAR(1000),
                                "part" VARCHAR(300),
                                "numbers" INTEGER,
                                "fk_parts_series" INTEGER,
                                FOREIGN KEY ("fk_parts_series") REFERENCES "SERIES" ("id")
                                );
    """);
    // Create watched Table
    //
    db.execute("""
             CREATE TABLE 
                      "WATCHED" (
                                 "id" INTEGER PRIMARY KEY AUTOINCREMENT,
                                  "name" VARCHAR(50) ,
                                  "no" VARCHAR(100) ,
                                  "video_url" VARCHAR(500) UNIQUE,
                                  "image_url" VARCHAR(500) UNIQUE
                              );
    """,
    );


  }
  Future<List<List<int>>> createData(Database db,)async{

    return
    [
     await createCategory(db),
      //''
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات مارتن كامل','url_image':'https://pbs.twimg.com/media/F8YrhWRWEAAGOT9.jpg','fk_series_category':10}),
          [
            PartsModel.fromMap({'url':'PLwO8kxyk_09wBknfHH6MyVi1DXyOX1Pk8','url_img':'https://i.ytimg.com/vi/2YPoGsPFs74/maxresdefault.jpg','part':'مغامرات مارتن مستري','numbers':65,'fk_parts_series':0}),

          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون أسطورة الذهب','url_image':'https://media0043.elcinema.com/uploads/_315x420_46f67f0cf66d660f3c61e9b1b58127d1c3c251f75b44fc6876f57c8e3df3b523.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLr1-u2E9gH9MFBsxksy08F_pVwV1eFetN','url_img':'https://pm1.aminoapps.com/6826/2c3e6f3e1297d193224e22e7ab6b816308e32e78v2_hq.jpg','part':'أسطورة الذهب - مدبلج','numbers':25,'fk_parts_series':0}),

          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات كاليميرون','url_image':'https://media0043.elcinema.com/uploads/_315x420_46f67f0cf66d660f3c61e9b1b58127d1c3c251f75b44fc6876f57c8e3df3b523.jpg','fk_series_category':10}),
          [
            PartsModel.fromMap({'url':'PLC5B917B907C983E5','url_img':'https://www.tvtime.com/_next/image?url=https%3A%2F%2Fartworks.thetvdb.com%2Fbanners%2Ffanart%2Foriginal%2F131141-6.jpg&w=3840&q=75','part':'مغامرات كاليميرون','numbers':57,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':' الماسة الزرقاء','url_image':'https://upload.wikimedia.org/wikipedia/ar/thumb/5/52/NadiaTheSecretOfBlueWater.jpg/237px-NadiaTheSecretOfBlueWater.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLqBpCwNqJdMt2PPbYGRxKyWf5L9DMefOi','url_img':'https://i.ytimg.com/vi/PHr-0pPxt58/maxresdefault.jpg','part':'الماسة زرقاء،','numbers':37,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ماشا والدب','url_image':'https://images.justwatch.com/poster/302440411/s718/msh-w-ldb.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLIjG_rA4zcnkEIuatSdbFMPFG9lAvrsVq','url_img':'https://cdn.al-ain.com/lg/images/2020/11/24/176-115303-masha-and-bear-world-most-popular-children-film_700x400.jpg','part':'ماشا والدب','numbers':68,'fk_parts_series':6}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':' توم و جيري جديد','url_image':'https://m.media-amazon.com/images/I/61gbL2211zL._AC_UF894,1000_QL80_.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLJYf0JdTApCqAbZImkQagXEuByh-b_7To','url_img':'https://data.arab48.com/data/news/2020/02/10/Croped/20200210035225.jpg','part':'توم و جيري جديد','numbers':529,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'إيروكا','url_image':'https://pm1.aminoapps.com/6884/01dabaa7da280c14cbd35cebf4a30a25d7757e14r1-1398-1000v2_uhq.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAcM0EEs3g9vTwdUQ3OWbtZ7','url_img':'https://i.ytimg.com/vi/Xmm5l2WfKow/maxresdefault.jpg','part':'إيروكا','numbers':50,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل وودي نقار الخشب ','url_image':'https://pbs.twimg.com/profile_images/425338163566239744/Nl7cuOQv_400x400.jpeg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdrDqLvFJdL9tDEVo-vKkaC','url_img':'https://i.ytimg.com/vi/T9zxggB8518/maxresdefault.jpg','part':' وودي نقار الخشب ','numbers':40,'fk_parts_series':16}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'بلاك كات','url_image':'https://pm1.aminoapps.com/6938/e251113032f6d6c24433402e820d652f50d0d8f1r1-499-600v2_uhq.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLok2BuSLKIC_mKstWR8AU8ACATwClquXK','url_img':'https://www.spacetoonfan.com/wp-content/uploads/2022/10/ce0d23d69cc03de30d780a362a5c0d04-2844-backdrop.jpg','part':'بلاك كات (القط الأسود)','numbers':24,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'توم سوير','url_image':'https://prod-cdn-static-1.intigral-ott.net/imagizer/1280x0@75/https://s3-eu-west-1.amazonaws.com/rockettv.media.images/content.lite/Portrait/S0010111.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap( {'url':'PLwXTrQ2dK9Ora1ENoDrD-BvgyPukeDt8k','url_img':'https://i.ytimg.com/vi/p55huzUzVSo/maxresdefault.jpg','part':'الأول','numbers':49,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل أبطال الكره','url_image':'https://static.wikia.nocookie.net/international-entertainment-project/images/1/17/%E3%82%A4%E3%83%8A%E3%82%BA%E3%83%9E%E3%82%A4%E3%83%AC%E3%83%96%E3%83%B3GO_poster_%28Arabic%29.png/revision/latest?cb=20240103004104','is_favorite':'1','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAcsZVzWrcdppEp8e8icrDO5','url_img':'https://i.ytimg.com/vi/C2REnOpDQbM/maxresdefault.jpg','part':'الأول','numbers':52,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL2EIES5lPoGJV6cPtJQGCitbUCtnGAAZX','url_img':'https://i.ytimg.com/vi/C2REnOpDQbM/maxresdefault.jpg','part':'الثاني','numbers':26,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL7SSu93IxkAdCSV4u6oqbbmyRSB-G5Q1r','url_img':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQXXKIjIzsLD_F2H0mYDxvzC_FL_KfZyo-Vug&usqp=CAU','part':'الثالث','numbers':26,'fk_parts_series':2}),
            PartsModel.fromMap({'url':'PL7SSu93IxkAdXUz_tBKRxik0Y3X7J9AmB','url_img':'https://image.tmdb.org/t/p/w780/zy2FjD2aAIYKPtvlsEgr7zZwtsB.jpg','part':'الرابع','numbers':20,'fk_parts_series':2}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أسطورة طرزان','url_image':'https://i.ytimg.com/vi/IvL6onOMlOM/maxresdefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAeWcxWigJldcX6bQ6nzq8eN','url_img':'https://i.ytimg.com/vi/uUSaZRdmX-Y/maxresdefault.jpg','part':'الاول','numbers':28,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أبطال الكره الفرسان','url_image':'https://i.ytimg.com/vi/n-jdoBX6l18/maxresdefault.jpg','is_favorite':'1','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAciEh-ZRudPGjlL3Fw9dj1c','url_img':'https://i.ytimg.com/vi/n-jdoBX6l18/maxresdefault.jpg','part':'الأول','numbers':52,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL7SSu93IxkAdceBTlxF-Oa4ZeiY-aMJkC','url_img':'https://i.ytimg.com/vi/n-jdoBX6l18/maxresdefault.jpg','part':'الثاني','numbers':26,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL7SSu93IxkAdwKo5sHuWYdsHk2JTHKNp3','url_img':'https://i.ytimg.com/vi/n-jdoBX6l18/maxresdefault.jpg','part':'الثالث','numbers':26,'fk_parts_series':2}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أبطال الكره اريس','url_image':'https://generation-nintendo.com/images/news/fs93wlgk.png','is_favorite':'1','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAcHVfwGzrBWPlPDnnkW3E92','url_img':'https://generation-nintendo.com/images/news/fs93wlgk.png','part':'الأول','numbers':52,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL7SSu93IxkAeBUWJmAB0uc28zcLLt1n4W','url_img':'https://generation-nintendo.com/images/news/fs93wlgk.png','part':'الثاني','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await  createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل نقار الخشب','url_image':'https://yt3.googleusercontent.com/ytc/AIdro_nDCEQ2doB-DI6UL9Sqe2tba3wD5s_Xcwz4GGMa=s900-c-k-c0x00ffffff-no-rj','is_favorite':'1','fk_series_category':3,}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdW2TWzswKmQzyflL1B796p','url_img':'https://pbs.twimg.com/media/EHD76tfX4AAu9Ld.jpg','part':'نقار الخشب','numbers':49,'fk_parts_series':3}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'منوعات سفنج بوب ','url_image':'https://upload.wikimedia.org/wikipedia/ar/thumb/7/7c/%D8%B3%D8%A8%D9%88%D9%86%D8%AC_%D8%A8%D9%88%D8%A8_%D8%B3%D9%83%D9%88%D9%8A%D8%B1_%D8%A8%D8%A7%D9%86%D8%AA%D8%B3.svg/640px-%D8%B3%D8%A8%D9%88%D9%86%D8%AC_%D8%A8%D9%88%D8%A8_%D8%B3%D9%83%D9%88%D9%8A%D8%B1_%D8%A8%D8%A7%D9%86%D8%AA%D8%B3.svg.png','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLFmLgj33u1WLOszM8rm9RDc56d0UCu0kZ','url_img':'https://i0.wp.com/abunawaf.com/wp-content/uploads/2016/02/sponge-bob.jpg?fit=1920%2C1080&ssl=1','part':'سفنج بوب','numbers':230,'fk_parts_series':5}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'منوعات غامبول','url_image':'https://pm1.aminoapps.com/7153/31381586626718bd67a64994818e3d2738dd4309r1-736-944v2_uhq.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLtd6aCeJdzp4M6BIoBrz5siThXca31B10','url_img':'https://static.sayidaty.net/styles/1375_scale/public/2018/09/11/4108706-1059426038.jpg','part':'الاول','numbers':499,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل كوكوتاما ','url_image':'https://i.ytimg.com/vi/CkciwBo79r8/maxresdefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAe5Hm3hwH-B4k8wYRxwM9LM','url_img':'https://i.ytimg.com/vi/mdw_jcvhpGo/maxresdefault.jpg','part':'الاول','numbers':51,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'منوعات درايمون ','url_image':'https://www.kids.almo7eb.com/thumbs/2021/05/1780837627_Doraemon.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAfilXaWUkyfhyROxqVhSOGQ','url_img':'https://image.tmdb.org/t/p/original/cM8RecHR5BoM7OqeFNUIHGhii2o.jpg','part':'الاول','numbers':95,'fk_parts_series':0}),
            // PartsModel.fromMap({'url':'PLiriHSGdU1kJU1hTWWjmjBAr77eFKZMmj','url_img':'https://i.ytimg.com/vi/_NZiNyfJCJM/hqdefault.jpg?sqp=-oaymwEcCOADEI4CSFXyq4qpAw4IARUAAIhCGAFwAcABBg==&rs=AOn4CLDKxBXpQZt2BkRXyhfoUY8YJ5JvOg','part':'الثاني','numbers':50,'fk_parts_series':0}),
            // PartsModel.fromMap({'url':'PLiriHSGdU1kILjO8wpYHGjl3RCClnyLTH','url_img':'https://i.ytimg.com/vi/G2LzgHRUWRc/maxresdefault.jpg','part':'الثالث','numbers':15,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل الأميرة سندريلا ','url_image':'https://amwcdn.com/featured/15556/conversions/ac770323ed-large-featured.webp','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PLENS3d3sMIWkSkFrU1yS7k3pT0_gRQdsf','url_img':'https://assets.annahar.com/ContentFilesArchive/314918Image1-1180x677_d.jpg?version=2004480','part':'الأول','numbers':26,'fk_parts_series':10}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل البوْساء ','url_image':'https://egydead.space/wp-content/uploads/2018/09/%D9%83%D8%B1%D8%AA%D9%88%D9%86-%D8%A7%D9%84%D8%A8%D8%A4%D8%B3%D8%A7%D8%A1.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzOOfzKEVGkl875MCLOxPkhh','url_img':'https://play-lh.googleusercontent.com/d5XXxI3okbpz2qGej9IsmIdZVVLqaDqTE2QpAIheqdcHriET6f695kk5KLXyhj3Pm7Q=w1024-h500','part':'الاول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل أنا و أخي ','url_image':'https://i1.sndcdn.com/artworks-000215801477-4so5ba-t500x500.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAfcUz0x7qERgQP3bN7UECpW','url_img':'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEheOxn5nm6nzURygQPo_6f8qy__st_-9BAX823-0mYMao5It7dvyXe-01t9HHFsBg-_eM1kE_vDmD4Tc02VO92wVzrTT2ar1FeWzsbLk_cD03nBkcPHuDkDqw9NB_37y6q6W-qDKZz_xnOo1rq5-QF1aKFcqbXY2Jh963APkBOUyDfvXyR8YiFhVqALTA/s640/Painter%20Academy%20%E2%80%AB(1)%E2%80%AC%20%E2%80%AB%E2%80%AC.jpg','part':'الأول','numbers':36,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل نموش ','url_image':'https://www.kids.almo7eb.com/thumbs/2017/01/183355961_7.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdwBk2kla7lLTtx0Y47laAQ','url_img':'https://i.ytimg.com/vi/ekVn98E7sVo/mqdefault.jpg','part':'الأول','numbers':23,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل المدافعون ','url_image':'https://i1.sndcdn.com/artworks-000080443688-5bz8oi-t500x500.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLUZkLu-k1Fyx5C2K5I67T9J3i4K8NVuJU','url_img':'https://i.ytimg.com/vi/sml5T-QseU0/hqdefault.jpg','part':'الأول','numbers':26,'fk_parts_series':14}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل المتحريه إنجي ','url_image':'https://www.arteenz.com/files/image/hqdefault_10224.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLyqm9JxlG4o0mKI9akJtJ3oegMSg4uB-3','url_img':'https://www.arteenz.com/files/image/hqdefault_10214.jpg','part':'4','numbers':26,'fk_parts_series':0}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل فلونه ','url_image':'https://qesatt-felem.org/upload/2021/02/1934017357_flona.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL7MUR3BzAAjXkLxktMSYUa4Y98N5OQRZz','url_img':'https://occ-0-2794-2219.1.nflxso.net/dnm/api/v6/E8vDc_W8CLv7-yMQu8KMEC7Rrr8/AAAABefubLoqrN0EJ7tgekw8KcbXTLeZSCtFfg3gA1OspyVrir7223hNWUTcCPvnOyoLWQws1s6CQaStlBTrFmllQqH6_uqvcwtQuSmq.jpg?r=516','part':'الأول','numbers':63,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أسرار المحيط','url_image':'https://i1.sndcdn.com/artworks-000105692534-9fv5wy-t500x500.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzMaJtAtZ_53_p2YsnZgl78D','url_img':'https://img2.bokracdn.com/newbokra//19-01-2014/800x440/2maxresdefault.jpg','part':'الأول','numbers':40,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'روبن هود','url_image':'https://i1.sndcdn.com/artworks-000165546907-93b7i1-t500x500.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLyqm9JxlG4o1qoC3rGze75zJeruCZho_Q','url_img':'https://image.winudf.com/v2/image/Y29tLnk4ODgucm9iaW5ob29kX3NjcmVlbl8wXzE1MzkxNTg0NjJfMDcy/screen-0.jpg?fakeurl=1&type=.webp','part':'الأول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await  createSeries(
          db,
          SeriesModel.fromMap({'name':'بيل وسبيستيان','url_image':'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEgx56944RhRRvXswNatzQlD9o0U7zuR-m42_jM-Yvoa1Ws04skwTmoJCtFCrFvF1C_KxVSj-E-iVhPlSfp6dlmaqjRHWhp63eaKw5sKcFBJmRHttSEBP-6_2fsCWDvpG9qFQ5BR7SkK8jsy/s1600/%25D8%25A8%25D9%258A%25D9%2584+%25D9%2588%25D8%25B3%25D8%25A8%25D8%25B3%25D8%25AA%25D9%258A%25D8%25A7%25D9%2586.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PLubUe9Pjdi34Fxti03Pe63M2KUKtXsUIz','url_img':'https://i.ytimg.com/vi/MwxXuwfzxhw/hqdefault.jpg','part':'الأول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'دروب ريمي','url_image':'https://i.pinimg.com/564x/de/4f/b6/de4fb6ef3d67fc65900fe18aba4d5484.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAcYMvKggn6GWilNMXCHs8Ms','url_img':'https://www.albawabhnews.com/upload/photo/parags/301/8/70.jpg','part':'الأول','numbers':28,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'بوليانا','url_image':'https://pbs.twimg.com/media/CwXttiCXUAEw3nd.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzM9usRQEubl7vfN29lRVGMP','url_img':'https://admango.cdn.mangomolo.com/analytics/uploads/71/61f1c0ef33.jpg','part':'الأول','numbers':87,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':' نوار - جنئ','url_image':'https://www.arabic-toons.com/images/anime/cat_1415963050.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzPT2MJqbM0q_I7Ov5brskmk','url_img':'https://nojomy.com/wp-content/uploads/2017/08/word-image-26.jpeg','part':'الأول','numbers':44,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات سندباد','url_image':'https://upload.wikimedia.org/wikipedia/ar/1/1c/%D8%B3%D9%86%D8%AF%D8%A8%D8%A7%D8%AF_%28%DA%A9%D8%A7%D8%B1%D8%AA%D9%88%D9%86%29.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLEygeuT42-rtp4-vEHZ6hesWhlexkKoVt','url_img':'https://i.ytimg.com/vi/qlardR_zG6w/maxresdefault.jpg','part':'الأول','numbers':54,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'فادي بائع الحليب','url_image':'https://i1.sndcdn.com/artworks-000132778760-wug9en-t500x500.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdgHUC0GcJoFjQpTWVzFyI4','url_img':'https://shahid.mbc.net/mediaObject/2021/Bedour/bedour2/Thump_Clean_The_Dog_of_Flanders/original/Thump_Clean_The_Dog_of_Flanders.jpg?height=360&width=480&croppingPoint=tc&version=1&type=webp','part':'الأول','numbers':41,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مدرسة الكونغ فو','url_image':'https://i1.sndcdn.com/artworks-000089014213-xnv80c-t500x500.jpg','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAeU__y3oopf60dqE4J6PgYh','url_img':'https://admango.cdn.mangomolo.com/analytics/uploads/71/61f1c35776.jpg','part':'الأول','numbers':25,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'هزيم الرعد','url_image':'https://i1.sndcdn.com/artworks-000089015881-a590of-t500x500.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLUZkLu-k1FywKF8aOW7z8zS2QI-T3_oEm','url_img':'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEhXHvN6MPK6TfIa6KyHTXOekCy3cesrZYHGY7u0bYuJZnfQL4pPEO1KFxR0Lsrt8aj7IthsiAr7FxlMzVyLm-_vFBfPLevueT1eergZTDQgDqftz0tsD-A7V7Z2lufwcJukeNjwpE-_IIYn/s1600/%25D9%2587%25D8%25B2%25D9%258A%25D9%2585+%25D8%25A7%25D9%2584%25D8%25B1%25D8%25B9%25D8%25AF.jpg','part':'الأول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await  createSeries(
          db,
          SeriesModel.fromMap({'name':'طمطوم','url_image':'https://pbs.twimg.com/media/Ev0CucjWgAMSYWv.jpg:large','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAfcbXJ7VoWlX6gUGbQRzpP8','url_img':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQErAWlM2fophUyiNAelk_1pFqbNrcDQEIclw&usqp=CAU','part':'الأول','numbers':40,'fk_parts_series':0}),
          ]
      ),
      await  createSeries(
          db,
          SeriesModel.fromMap({'name':'الكبتن ماجد','url_image':'https://al-bawaaba.com/wp-content/uploads/2024/01/%D9%85%D8%A7%D8%AC%D8%AF.jpg','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PL0EspT3XLWi0pfYToyPpPhMNYsDCQiRCE','url_img':'https://images.ntviraq.com/nrtarabic/512024423800_40.jpg','part':'الأول','numbers':55,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الكبتن رابح','url_image':'https://i1.sndcdn.com/artworks-000098696366-5fm3tu-t500x500.jpg','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PLyqm9JxlG4o0z8txwmnUr9waEcXvwtaCV','url_img':'https://cdn.sotor.com/thumbs/fit630x300/25240/1575229911/%D9%85%D8%B9%D9%84%D9%88%D9%85%D8%A7%D8%AA_%D8%B9%D9%86_%D9%83%D8%B1%D8%AA%D9%88%D9%86_%D8%A7%D9%84%D9%83%D8%A7%D8%A8%D8%AA%D9%86_%D8%B1%D8%A7%D8%A8%D8%AD.jpg','part':'الأول','numbers':49,'fk_parts_series':0}),
          ]
      ),
      await  createSeries(
          db,
          SeriesModel.fromMap({'name':'التنين الأزرق','url_image':'https://www.arabic-toons.com/images/anime/cat_1413948011.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzN9JUr3L3XGmslhcNuWaX6K','url_img':'https://i.ytimg.com/vi/G4VT-Yn-3ZQ/hqdefault.jpg','part':'الأول','numbers':49,'fk_parts_series':32}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'صاحب الظل الطويل','url_image':'https://pbs.twimg.com/profile_images/1054169521211273217/tdCjWhiT_400x400.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL8ZmCTz3s11Ny5SMrK5sg0xYZVi_KddV_','url_img':'https://tarfehat.com/wp-content/uploads/2023/03/121.png','part':'الأول','numbers':40,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'إيداتين جمب','url_image':'https://egydead.space/wp-content/uploads/2023/08/%D8%A7%D9%86%D9%85%D9%8A-Idaten-Jump-2005-%D9%85%D8%AA%D8%B1%D8%AC%D9%85.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLRrOSZ-xL5qBTiICtl6m9m2_B63E8iYMN','url_img':'https://i.ytimg.com/vi/iWvuysTuBZM/hqdefault.jpg','part':'الأول','numbers':50,'fk_parts_series':34}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سالي','url_image':'https://i.ytimg.com/vi/h8EFQyu4B2Q/hqdefault.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdwkZEtdR43AeTZ2GFTmSQa','url_img':'https://i.ytimg.com/vi/jGsEIPfqY40/hq720.jpg?sqp=-oaymwEXCK4FEIIDSFryq4qpAwkIARUAAIhCGAE=&rs=AOn4CLDXf2AgMO-7d61OAc8FOgwuABLZOQ','part':'الأول','numbers':46,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ماوكلي فتى الأدغال','url_image':'https://ak-asset.jarir.com/akeneo-prod/asset/m1images/3/4/340068.jpeg','fk_series_category':1}),
          [
            PartsModel.fromMap( {'url':'PLnnfrPnOX_MtZj1fbH5R8y0zPtYoAuTsJ','url_img':'https://cdn.sotor.com/thumbs/fit630x300/25130/1575039321/%D9%85%D8%B9%D9%84%D9%88%D9%85%D8%A7%D8%AA_%D8%B9%D9%86_%D9%83%D8%B1%D8%AA%D9%88%D9%86_%D9%85%D8%A7%D9%88%D9%83%D9%84%D9%8A_%D9%81%D8%AA%D9%89_%D8%A7%D9%84%D8%A3%D8%AF%D8%BA%D8%A7%D9%84.jpg','part':'الأول','numbers':52,'fk_parts_series':0}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كعبول وعبقرينو','url_image':'https://pbs.twimg.com/media/DLywFYOW4AAerWB.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap( {'url':'PL7SSu93IxkAelz82TfjdbmncDF8FGw-Ec','url_img':'https://www.elbalad.news/Upload/libfiles/859/4/231.jpg','part':'الأول','numbers':54,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سبيرو','url_image':'https://www.arabic-toons.com/images/anime/cat_1469183496.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap( {'url':'PLFbC5zl2ZNqQ2BTJnb01oGS1dSqrdkb-T','url_img':'https://i.ytimg.com/vi/pysgFbW2Ri8/maxresdefault.jpg','part':'الأول','numbers':45,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'لوز وسكر','url_image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-W-KYb_3DgU4Mw2RQIh4M9_gNnDt01OOvUiwyI9QivXCErjcTwbdIRC2nMrJclvUaedM&usqp=CAU','fk_series_category':8}),
          [
            PartsModel.fromMap( {'url':'PL7SSu93IxkAe3BGedwSE-PQoHSwv6-pJ3','url_img':'https://pbs.twimg.com/profile_images/1306736666669965315/gFQEoRXS_400x400.jpg','part':'الأول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      //https://masadorasub.files.wordpress.com/2022/01/poster1-2.jpg?w=1200
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أنا و أخواتي','url_image':'https://masadorasub.files.wordpress.com/2022/03/masadorasubtsuyoshi-shikkari-shinasai-ep005.mkv_snapshot_08.32_2022.03.27_18.55.10.jpg?w=640','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAcpeDlB3Z36rQlScEqKonS-','url_img':'https://masadorasub.files.wordpress.com/2022/03/masadorasubtsuyoshi-shikkari-shinasai-ep005.mkv_snapshot_08.32_2022.03.27_18.55.10.jpg?w=640','part':'الأول','numbers':112,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مخلص صديق الحيوان','url_image':'https://i1.sndcdn.com/artworks-000062616106-ewq92o-t500x500.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLvWG52NCXaoHPaEkC7oGHvA6Co4-DTCdE','url_img':'https://ageb.net/wp-content/uploads/2019/11/378-11.jpg','part':'الأول','numbers':25,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات فريد','url_image':'https://www.kids.almo7eb.com/thumbs/2020/01/1859355497_farid.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAd0bSMFvZWtg1aFNfd0wI7J','url_img':'https://i.ytimg.com/vi/tRK84KV-OBE/hqdefault.jpg','part':'الأول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سندباد  بحار من بلادالعرب','url_image':'https://dvdyati.net//media/prod_20131111121820.jpeg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAeQ4wIMjMs-oT7jhW1RSOjK','url_img':'https://i.ytimg.com/vi/rDkgafHZKKw/hqdefault.jpg','part':'الأول','numbers':25,'fk_parts_series':45}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'فريق المهارة','url_image':'https://i.ytimg.com/vi/3bSSqgam768/hqdefault.jpg','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PLRrOSZ-xL5qBAaqWMT95nHDuP3LyW9X-H','url_img':'https://i.ytimg.com/vi/3bSSqgam768/hqdefault.jpg','part':'الأول','numbers':26,'fk_parts_series':45}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الرمية الملتهبة','url_image':'https://pbs.twimg.com/media/FipLvQ3XkAABZs6.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLugYF_rArxY0ajF9CULjjy9tEpnxeyYo0','url_img':'https://i.ytimg.com/vi/bRUdWm0DaYg/maxresdefault.jpg','part':'الأول','numbers':46,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات سنان','url_image':'https://i.ytimg.com/vi/r2pJdA7Lu7w/hqdefault.jpg?sqp=-oaymwEmCOADEOgC8quKqQMa8AEB-AG-AoAC8AGKAgwIABABGD4gVyhlMA8=&rs=AOn4CLAaC1TztAZQVeA-5l0PX71JhxeYcg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLWQX6fH_qAY_kWwLkbvVwCihf8iN_8QK4','url_img':'https://i.ytimg.com/vi/DlQOpEDlQZI/sddefault.jpg','part':'الأول','numbers':100,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الحديقه السريه','url_image':'https://pm1.aminoapps.com/6871/6a285067ada71720b5cf1463cb943c83dc2120d5r1-240-320v2_uhq.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAeSTRyEKUNXx53YSw-vDj0b','url_img':'https://www.spacetoonfan.com/wp-content/uploads/2022/09/EX2qFLX7GDbU9IhUdcaDXAHaEK.jpg','part':'الأول','numbers':40,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سيمسالا','url_image':'https://stardima.vip/watch/wp-content/uploads/2021/12/6103a3368-1-185x210.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLyqm9JxlG4o2ADXH949f-ocARC3aWB5DS','url_img':'https://i.ytimg.com/vi/qMfPzVX0BdY/maxresdefault.jpg','part':'الأول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الليث الأبيض','url_image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTESZShw6H_3lWcsCA2BuEZnjATlW2xBw-omPHEARzjCsZoINsbBTje6iyiulE7wbR4Zmc&usqp=CAU','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL95BEaYGrwEc22B-SMGJVGifufvcMVhri','url_img':'https://images2.imgbox.com/2d/f0/EGyuEs58_o.jpg','part':'الأول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ايرون كيد','url_image':'https://image.tmdb.org/t/p/original/56W87moPcFL2bkzHjZBIUowElu1.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAcfrLa02ll50m1DfpKcQNm2','url_img':'https://i.ytimg.com/vi/ozzqHUHUzIs/maxresdefault.jpg','part':'الأول','numbers':25,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سبيدر مان','url_image':'https://i.ytimg.com/vi/bFYrq-5LMWQ/hqdefault.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL2zFTAVnMs9OC9kofu26CDbxoN_mZQJmp','url_img':'https://i.ytimg.com/vi/bFYrq-5LMWQ/hqdefault.jpg','part':'الأول','numbers':25,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سوبر مان','url_image':'https://i.ytimg.com/vi/rF2p3AtKwH0/hqdefault.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLX1XJ9vHR4M8s-VM5No2Cfl-qvy2uAblx','url_img':'https://i.ytimg.com/vi/UI_XXxfGtNw/maxresdefault.jpg','part':'الأول','numbers':35,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'بيدمان كروس فاير','url_image':'https://images.justwatch.com/poster/142228836/s592/kurosuhuaito-bidaman','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PLX1XJ9vHR4M8s-VM5No2Cfl-qvy2uAblx','url_img':'https://www.justwatch.com/images/backdrop/307160624/s640/kurosuhuaito-bidaman/kurosuhuaito-bidaman','part':'الأول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون ساندوكان','url_image':'https://i.ytimg.com/vi/s1CAgw78LZk/maxresdefault.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLac6irFIOYhP_bO9rQxyNLQi3Dg3N5Hol','url_img':'https://i.ytimg.com/vi/Mgwjx7E2lSw/hqdefault.jpg','part':'الأول','numbers':23,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أبل وأنيون','url_image':'https://i.ytimg.com/vi/y4pe_rcFd1Q/maxresdefault.jpg','fk_series_category':6}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAfA7X5vtVNTszre_E0wAiqN','url_img':'https://i.ytimg.com/vi/LFbKuXLqi0g/maxresdefault.jpg','part':'الأول','numbers':35,'fk_parts_series':0}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أبطال التانتيز','url_image':'https://i.ytimg.com/vi/VMvXYYOD5No/maxresdefault.jpg','fk_series_category':6}),
          [
            PartsModel.fromMap({'url':'PLcrApfnvcfVw8109V5oSIBQXZ9BRUmeCw','url_img':'https://i.ytimg.com/vi/np0ckm_PzmU/maxresdefault.jpg','part':'الأول','numbers':73,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'هيرو إنسايد','url_image':'https://i.ytimg.com/vi/VL7bxFfmvxY/sddefault.jpg','fk_series_category':6}),
          [
            PartsModel.fromMap({'url':'PLBMgmF_DRtDyh8fJKR0ZkKvYRvamp6Xx0','url_img':'https://i.ytimg.com/vi/VL7bxFfmvxY/sddefault.jpg','part':'الأول','numbers':4,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'بيف وهيركول','url_image':'https://i.ytimg.com/vi/wo4egNYwz3o/sddefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLuKkhGgap14CFcRhEpeB-La_yR26KJ0_-','url_img':'https://i.ytimg.com/vi/LBLfzkEupt8/hqdefault.jpg','part':'الأول','numbers':96,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'القط ميكان','url_image':'https://i.ytimg.com/vi/021U2UeevD8/hqdefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzOX5e2fGZjwAsRnnA7-pY6N','url_img':'https://i.ytimg.com/vi/Qd3FS-I9DBI/sddefault.jpg','part':'الأول','numbers':20,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'حكايات عالمية','url_image':'https://i1.sndcdn.com/artworks-000297183771-gc9gee-t500x500.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PLwt50ce1o3VZ0Mymm-R2LEp38RGnR14M3','url_img':'https://i.ytimg.com/vi/0O64bJWhE54/hqdefault.jpg','part':'الأول','numbers':155,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'حكايات ما أحلاها','url_image':'https://s1.dmcdn.net/v/TX9_w1XrMBmmTpxe8/x720','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PLwt50ce1o3VZ0Mymm-R2LEp38RGnR14M3','url_img':'https://pm1.aminoapps.com/7003/c5e14a28081a31aff2c2989f47a0361632742047r1-320-180v2_00.jpg','part':'الأول','numbers':25,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ليدي جويل','url_image':'https://i.ytimg.com/vi/VepMOqE7o6g/sddefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL9v5YJzrl4f6S7mypxjgMsESB6QZe9j26','url_img':'https://i.ytimg.com/vi/VepMOqE7o6g/sddefault.jpg','part':'الأول','numbers':25,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'تشيلي ويلي','url_image':'https://www.arteenz.com/files/image/hqdefault_1692357502.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAeVTcouCasBFxEW7QMTGXFj','url_img':'https://i.ytimg.com/vi/qu-LVcLX6Ko/hq720.jpg','part':'الأول','numbers':81,'fk_parts_series':0}),
          ]
      ),
      // await createSeries(
      //     db,
      //     SeriesModel.fromMap({'name':'منوعات من بطاريق مدغشقر','url_image':'https://i.ytimg.com/vi/2Wyd3iTo6Ro/maxresdefault.jpg','fk_series_category':3}),
      //     [
      //       PartsModel.fromMap({'url':'PLK9iF5nmBQz3mqDmi8OXHk8phl564rkXm','url_img':'https://i.ytimg.com/vi/2Wyd3iTo6Ro/maxresdefault.jpg','part':'الأول','numbers':23,'fk_parts_series':0}),
      //     ]
      // ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'توم و جيري','url_image':'https://mj.bald-news.com/wp-content/uploads/2023/07/%D9%82%D9%86%D8%A7%D8%A9-%D8%AA%D9%88%D9%85-%D9%88%D8%AC%D9%8A%D8%B1%D9%8A.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLQ_rHkDJDY19umYEzk8ft-ZGVMAjloTDq','url_img':'https://i.ytimg.com/vi/bRj9VFrYIYs/maxresdefault.jpg','part':'الأول','numbers':376,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل أسطورة زورو','url_image':'https://prod-cdn-static-1.intigral-ott.net/imagizer/1280x0@75/http://s3-eu-west-1.amazonaws.com/rockettv.media.images/content.lite/Portrait/S0010251.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL6L9jX7J_4HnTVZwr_OyaQEK-RjimdZRb','url_img':'https://i.ytimg.com/vi/RoK3XOmXyro/maxresdefault.jpg','part':'الاول','numbers':52,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الجاسوسات','url_image':'https://i.ytimg.com/vi/-aqiLnYowh0/maxresdefault.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLW_bzFw3DF4xoRwQwklh48LCCGxJNhi_Q','url_img':'https://i.ytimg.com/vi/Bwp5-RBRq1M/maxresdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PLJfpX4B1O9VrbFohtz4Ia_Maq2ufUjetZ','url_img':'https://i.ytimg.com/vi/csSU6mhJOBI/maxresdefault.jpg','part':'الثاني','numbers':26,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PLtBz8kzlsmmuImYoDw8_9_HagNcyCYShb','url_img':'https://i.ytimg.com/vi/TiE7fXqd_YU/sddefault.jpg','part':'الثالث','numbers':23,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PLtBz8kzlsmmts123J8Tdil0CYkJxMspT5','url_img':'https://i.ytimg.com/vi/5Js6Cj-HJf8/hq720.jpg','part':'الرابع','numbers':15,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PLtBz8kzlsmmtJhJ9LbsS9W6jz6_yVRgFs','url_img':'https://i.ytimg.com/vi/mZOfeokvOG4/maxresdefault.jpg','part':'الخامس','numbers':25,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PLtBz8kzlsmmve04cVMwpo61DxX5CdBBXG','url_img':'https://i.ytimg.com/vi/3iOX-aOSXIE/hqdefault.jpg','part':'السادس','numbers':20,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كان ياما كان الحياة','url_image':'https://i.ytimg.com/vi/x4FcWA0P1Hk/sddefault.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PLbwI0LE0f2MFBGuzTX6k6iZrAeDvA1S2X','url_img':'https://i.ytimg.com/vi/x4FcWA0P1Hk/sddefault.jpg','part':'الاول','numbers':27,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سلاحف النينجا','url_image':'https://i.ytimg.com/vi/YBI4iWtk5sM/maxresdefault.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8LweIlR9kXOzw6MyUy7RgOAkf','url_img':'https://i.ytimg.com/vi/a9Qr2QtB0p0/hq720.jpg','part':'الاول','numbers':26,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PL0OQj_Md8Lwf3098GkSLO_yFLtKFfPuXj','url_img':'https://i.ytimg.com/vi/7oWNnY_xQuk/maxresdefault.jpg','part':'الثاني','numbers':26,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PL0T97JgqXAa15zMPowuQWP0M61oVmAkym','url_img':'https://i.ytimg.com/vi/3FCZDyvWMtw/hqdefault.jpg','part':'الثالث','numbers':26,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PL0T97JgqXAa3i-2MWdA2dkUp49jJ78IVJ','url_img':'https://i.ytimg.com/vi/ApB8Gff1UFk/maxresdefault.jpg','part':'الرابع','numbers':30,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PL0T97JgqXAa3i-2MWdA2dkUp49jJ78IVJ','url_img':'https://i.ytimg.com/vi/IsK2qHeoyCM/maxresdefault.jpg','part':'الخامس','numbers':15,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PL0OQj_Md8LwcOpyxDuXHldrFPeQERJm69','url_img':'https://i.ytimg.com/vi/nVGZd5FBMrE/maxresdefault.jpg','part':'السادس','numbers':26,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PL0OQj_Md8Lwfok0dsIVSIxjzKXongz9d5','url_img':'https://i.ytimg.com/vi/txhQnJzjvHI/hqdefault.jpg','part':'السابع','numbers':14,'fk_parts_series':1}),
          ]
      ),

      await createSeries(
        db,
        SeriesModel.fromMap({'name':'مملكة بوكيت','url_image':'https://i.ytimg.com/vi/MOX_x8FPFKs/maxresdefault.jpg','fk_series_category':4}),
        [
          PartsModel.fromMap({'url':'PLTofoV8bdsnr3cA4q5NbcNvYif72b7yac','url_img':'https://i.ytimg.com/vi/RUkANzhGodo/maxresdefault.jpg','part':'الاول','numbers':24,'fk_parts_series':1}),
        ]
    ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'صقور الارض','url_image':'https://i.ytimg.com/vi/PF_1lcQkhCU/maxresdefault.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAfHhVj6R6-VFEVKt8lDNufP','url_img':'https://i.ytimg.com/vi/PF_1lcQkhCU/maxresdefault.jpg','part':'الاول','numbers':49,'fk_parts_series':1}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'زهرة الجبل','url_image':'https://i.ytimg.com/vi/STc46_98DlY/hqdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLt_luoZum2FH_Msi8NSspTxQBXIHx-A_v','url_img':'https://i.ytimg.com/vi/HRZ_XdWerNk/hqdefault.jpg','part':'الاول','numbers':20,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أبي الحنون','url_image':'https://www.arteenz.com/files/image/hqdefault_6037.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAcUjgztKdUHquXri9Gn4MHJ','url_img':'https://i.ytimg.com/vi/R2VtZ4k3-5k/maxresdefault.jpg','part':'الاول','numbers':22,'fk_parts_series':1}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أجمل الحكايات','url_image':'https://i.ytimg.com/vi/A0yJh_4xWjg/mqdefault.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8LwfDpTJ73LeHLVLmvHFr-h8_','url_img':'https://i.ytimg.com/vi/A0yJh_4xWjg/mqdefault.jpg','part':'الاول','numbers':34,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'اسألوا لبيبة','url_image':'https://i.ytimg.com/vi/VHpPJj4XS1Y/mqdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAf33R_mHllwp6ETEltG1hTf','url_img':'https://i.ytimg.com/vi/ak8oFHxopVU/maxresdefault.jpg','part':'الاول','numbers':52,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أحلام هبه','url_image':'https://www.ooanime.com/files/98f4fb5360c9b22ab3d176c822061748.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8Lwc0etRhDDArmLEKUQkcj3Wa','url_img':'https://i.ytimg.com/vi/YzPmCSDs7Ec/hqdefault.jpg','part':'الاول','numbers':24,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PLYuKjNtqIbjlQjbHfADXdrixnnhcc5CmQ','url_img':'https://i.ytimg.com/vi/m9yxWVbzhWE/hqdefault.jpg','part':'الثاني','numbers':26,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أبطال الملاعب','url_image':'https://i.ytimg.com/vi/lewFMD099t8/sddefault.jpg','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8LwdOT8GkZYiIFdHlypq-PnpS','url_img':'https://i.ytimg.com/vi/rRUUUm8OzS0/sddefault.jpg','part':'الاول','numbers':51,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أمل البطل','url_image':'https://i.ytimg.com/vi/sgG9YfEypeA/sddefault.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8Lwf73maeuuuLqZJ3-9pdkBhX','url_img':'https://i.ytimg.com/vi/sgG9YfEypeA/sddefault.jpg','part':'الاول','numbers':51,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'افرح وامرح واتعلم','url_image':'https://i.ytimg.com/vi/zqgp1UrPbik/hqdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8LweEBqJbqA3Vx8DMZTxozBPr','url_img':'https://i.ytimg.com/vi/uqGgH-jRT9Y/hqdefault.jpg','part':'الاول','numbers':17,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'آله الزمان','url_image':'https://i.ytimg.com/vi/RASWnHc9vXM/mqdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8Lwe2C9KIInrqCZzgbEMNxevf','url_img':'https://i.ytimg.com/vi/aBn2tnlv65k/hqdefault.jpg','part':'الاول','numbers':24,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الف سؤال','url_image':'https://i.ytimg.com/vi/_d5cs7kU7n8/mqdefault.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8LwfI97QOU-ELzKOUOGVQL_z4','url_img':'https://i.ytimg.com/vi/JdbP3gjmFRQ/mqdefault.jpg','part':'الاول','numbers':33,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أسطورة محارب السيف','url_image':'https://stardima.vip/watch/wp-content/uploads/2024/04/zdqf9tFE_o5.png','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLPNk--coWEvXGMRXDZMu6i7IhoD6FqqFQ','url_img':'https://stardima.vip/watch/wp-content/uploads/2024/04/zdqf9tFE_o5.png','part':'الاول','numbers':28,'fk_parts_series':1}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أحلام وفرح','url_image':'https://i.ytimg.com/vi/VJu39XvYOsg/hqdefault.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAcuKeDkbmZeMRrFKdC6Dj2N','url_img':'https://i.ytimg.com/vi/9EcZdF7Coc8/hqdefault.jpg','part':'الاول','numbers':34,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أبطال التزلج','url_image':'https://i.ytimg.com/vi/MJ5zaGKazD4/maxresdefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8Lwdyf7wdm_qYJD6qqLbCh_OO','url_img':'https://www.arteenz.com/files/image/hqdefault_27847.jpg','part':'الاول','numbers':28,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أبطال السباق','url_image':'https://i.ytimg.com/vi/9UM4_kohJxE/sddefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8Lwe4DCn8qMX0C2Dbzkfuomfk','url_img':'https://i.ytimg.com/vi/9UM4_kohJxE/sddefault.jpg','part':'الاول','numbers':15,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أصدقاء في الوحه','url_image':'https://i.ytimg.com/vi/uWLd5FPrbxk/hqdefault.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8LwcvrLP7pjoeKy817SY4Ha38','url_img':'https://i.ytimg.com/vi/uWLd5FPrbxk/hqdefault.jpg','part':'الاول','numbers':51,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'روكي كات','url_image':'https://i.ytimg.com/vi/wZRN9l_mCnI/maxresdefault.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8LwdpVzjNNi-wnsnc0Y9xQyw2','url_img':'https://i.ytimg.com/vi/JTXyVhqEq44/maxresdefault.jpg','part':'الاول','numbers':51,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'السيدة ملعقه ','url_image':'https://i.ytimg.com/vi/gCC_M2cyHkM/hqdefault.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8LwdeGijCYRiqGiDxAxWAFd3c','url_img':'https://i.ytimg.com/vi/gCC_M2cyHkM/hqdefault.jpg','part':'الاول','numbers':121,'fk_parts_series':1}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات نغم','url_image':'https://i.ytimg.com/vi/dB_1anD_D3w/hqdefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8LwdVuATCuUvICKZkIMC10Crl','url_img':'https://i.ytimg.com/vi/2QbKVD2DjTM/maxresdefault.jpg','part':'الاول','numbers':50,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سانشيرو','url_image':'https://i.ytimg.com/vi/CLi7YA_GcjM/hqdefault.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAefz0Df_ZOVqqyM1U4A-yl5','url_img':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRm0Tv5jfnPBMnIbxMQVAJxwJs0RwtZobFKkSEIw5jnJA&s','part':'الاول','numbers':28,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'توته','url_image':'https://img1.od-cdn.com/ImageType-400/13469-1/%7B1A66F705-B9A3-4862-8BC9-8DF12C19DCA9%7DIMG400.JPG','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8LwdN1e8dePOyER5qmrPa-Zyx','url_img':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqir855Yx5mJF-YEB-gS6ReL3Ovnd7Hl9VlSTMAwHfaw&s','part':'الاول','numbers':2,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'حواديث أطفال','url_image':'https://mir-s3-cdn-cf.behance.net/projects/404/bd5602185007699.655c7646f18a5.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8LwfuH0JKzeEhE_3CXZGlTGBH','url_img':'https://mir-s3-cdn-cf.behance.net/projects/404/bd5602185007699.655c7646f18a5.jpg','part':'الاول','numbers':44,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات سنبل','url_image':'https://i.ytimg.com/vi/fRiInlRJrZ0/hqdefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL0OQj_Md8Lwdfu_Q9_XIzMiSMI9rGpX4g','url_img':'https://i.ytimg.com/vi/ZxzqSd0X88Q/maxresdefault.jpg','part':'الاول','numbers':51,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات سنجوب','url_image':'https://i.ytimg.com/vi/YJUzoVIZziA/hqdefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLyqm9JxlG4o0ZCqvB3IcNt5SLyyDVoMxa','url_img':'https://i.ytimg.com/vi/mtnpztMCtm8/maxresdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'القناص','url_image':'https://yt3.googleusercontent.com/LDNXJ04eXq2H_ndSgwYoy9fxqkBfAE7VUuhZpiO27PhzKUly9nbqmohreTNWgTTRVPBh07Dk7bo=s900-c-k-c0x00ffffff-no-rj','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAeXHzDIuXVev4FTQQrY90qD','url_img':'https://i.ytimg.com/vi/JOz8CVQjTuA/maxresdefault.jpg','part':'الاول','numbers':165,'fk_parts_series':1}),
          ]
      ),
      // await createSeries(
      //     db,
      //     SeriesModel.fromMap({'name':'ينبوع الاحلام','url_image':'https://i.ytimg.com/vi/q5zKtBzy-YY/hqdefault.jpg','fk_series_category':4}),
      //     [
      //       PartsModel.fromMap({'url':'PLkqNvz-EboCP0nInMllF0keNlX6MkRYI_','url_img':'https://i.ytimg.com/vi/zoel016e4nw/maxresdefault.jpg','part':'الاول','numbers':108,'fk_parts_series':1}),
      //     ]
      // ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'هايدي','url_image':'https://i.ytimg.com/vi/IPM-KnxvKyQ/maxresdefault.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdkhH0xW1UkoAzn_RZe8j9n','url_img':'https://i.ytimg.com/vi/JIEEFL5fbbU/maxresdefault.jpg','part':'الاول','numbers':53,'fk_parts_series':1}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'وادي الصبار','url_image':'https://i.ytimg.com/vi/ncubefBXJC8/maxresdefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLbwI0LE0f2MEc8U_L25nhrsE8qFJVrBdO','url_img':'https://i.ytimg.com/vi/ncubefBXJC8/maxresdefault.jpg','part':'الاول','numbers':27,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات منصور','url_image':'https://yt3.googleusercontent.com/EYj1hwfMlTU0afX5VQT2KCGpUBcWfzqYtjLHLKfYBr57535Pm18-fz6phbHihpmlGK7N5Nzv-A=s900-c-k-c0x00ffffff-no-rj','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL025TEvvX7hrWsrDgz3CAbAX1sXTAdekk','url_img':'https://www.e3lam.com/images/large/2022/10/FotoJet-2022-10-17T223802.999.jpg','part':'الاول','numbers':89,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'همتارو','url_image':'https://i.ytimg.com/vi/26n-MOn7zVM/hqdefault.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLQYvo6tUowb68J-u3eveS5C_tPUmV7t-5','url_img':'https://i.ytimg.com/vi/dpVLluK3ZJY/maxresdefault.jpg','part':'الاول','numbers':27,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات نودي','url_image':'https://i.ytimg.com/vi/T6u4qv2puvc/hqdefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLFbC5zl2ZNqQS1FmuhE1n77_j7-WZMRDg','url_img':'https://i.ytimg.com/vi/xjVpipqP4MY/maxresdefault.jpg','part':'الاول','numbers':27,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ارغاي الفارس النبيل','url_image':'https://i.ytimg.com/vi/WwgKMLvpGLc/hqdefault.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLfj2eTjRAdX3T5cVYQV8vWnL9mATIgT1T','url_img':'https://i.ytimg.com/vi/hj5R5K3c6ZE/maxresdefault.jpg','part':'الاول','numbers':27,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أوف سايد','url_image':'https://www.kids.almo7eb.com/thumbs/2022/02/953844441_Offside.jpg','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAfdwJ1tiquDVscXdOPkiWVw','url_img':'https://i.ytimg.com/vi/UlgvmjJEqBE/maxresdefault.jpg','part':'الاول','numbers':28,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أكاديمية الشرطة','url_image':'https://pm1.aminoapps.com/6903/f021dd38d7ded28f854bc2dc76eb3eee9f10ed67r1-2048-2048v2_hq.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLPViIQXbh0T5JbdaWpH28kGPz9Ax_PWUK','url_img':'https://i.ytimg.com/vi/0IeH_seQXC0/maxresdefault.jpg','part':'الاول','numbers':25,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كاليميرو','url_image':'https://spacetoon.com/media/7028d-.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLbwI0LE0f2MFADgQXz38UnCr7FP__EfZw','url_img':'https://i.ytimg.com/vi/LOJlxiaJSng/maxresdefault.jpg','part':'الاول','numbers':36,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'السراب أوفا','url_image':'https://anime.xotaku.com/media/2022/10/Fushigi-Yuugi-wp4.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLZB5-HkQsg_rOiGUGPvdXg612A3xqMLOi','url_img':'https://i.ytimg.com/vi/Gu6qNa_Cs_0/maxresdefault.jpg','part':'الاول','numbers':52,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PLZB5-HkQsg_q0S_qKShGS8P9TLl9y-O4u','url_img':'https://i.ytimg.com/vi/0qfAUvnOnto/hqdefault.jpg','part':'الثاني','numbers':4,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PLZB5-HkQsg_rdilkQes-DDdtkT5KMf7SB','url_img':'https://pm1.aminoapps.com/7293/63fe1c7547381bb7a33df2468d1a0154299135c4r1-512-384v2_hq.jpg','part':'الثالث','numbers':3,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PL7SSu93IxkAfvh_P0Y-sc6FAtv9q4wkRN','url_img':'https://i.ytimg.com/vi/f7T1JPfwj6U/hqdefault.jpg','part':'الرابع','numbers':6,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'بي بليد','url_image':'https://pm1.aminoapps.com/6929/707562e490ff47d413859525f3d6d9a18c3bd573r1-280-350v2_uhq.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PLRvKPYwL3XxKym1HdFrT0bXDjD-Q1lcTk','url_img':'https://i.ytimg.com/vi/6lKq3Wg7QiE/maxresdefault.jpg','part':'الاول','numbers':51,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PLRvKPYwL3XxKwQXel6k4PvFlgDbSoLKRj','url_img':'https://i.ytimg.com/vi/xZLGqCMOL4s/sddefault.jpg','part':'الثاني','numbers':32,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PL60QPLeFkhf8is_zwjTze-WSt4cR-Onvi','url_img':'https://pm1.narvii.com/6488/c499e304ee4901f858061f25d2c3fe4c6a9dec2b_hq.jpg','part':'االرايع','numbers':51,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PLr_icarcPcW8ABpa38Tb_rVx_GpIziDHb','url_img':'https://pm1.aminoapps.com/7361/e31dbdb32b2af59c12356b9c19f3d07c7b824888r1-1920-1080v2_uhq.jpg','part':'الخامس','numbers':52,'fk_parts_series':1}),
          ]
      ),


      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سيمبا','url_image':'https://cdn.arageek.com/magazine/2018/08/Simbam%C5%82ody-e1536317888314.png','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLtYlwAIR4kv-lv8W-zo97vxCUAEAmA2W3','url_img':'https://i.pinimg.com/736x/78/48/62/7848622117e234f87a23f884e4727715.jpg','part':'الاول','numbers':52,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'بليزينغ تيم','url_image':'https://images2.imgbox.com/e6/58/2qruMT1G_o.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAe3ptWqFn7219ulTc9Nuu-U','url_img':'https://i.ytimg.com/vi/6MRgoI5zxD0/hq720.jpg','part':'الاول','numbers':51,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ترانسفورمرز بريم','url_image':'https://media0043.elcinema.com/uploads/_320x_fba8a5cef286d53bff5bf75f91f9784a1649b254d01ba0337bebc35e51ae2943.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PL63nh2ym1no-5WylIDFe0zAzSewWpARNw','url_img':'https://m.media-amazon.com/images/S/pv-target-images/5af537741f2c243de221b58aa2bc181dab3d4aaaf6a6b6bc530dd6a6a5b19339._SX1080_FMjpg_.jpg','part':'الاول','numbers':26,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PL63nh2ym1no-rYF3fPSLwefyxcA3ewmXI','url_img':'https://i.ytimg.com/vi/wOHbrBHVmM0/maxresdefault.jpg','part':'الثاني','numbers':26,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PL63nh2ym1no_kw3jrlZimtHs0PpkwDlrP','url_img':'https://i.ytimg.com/vi/WT4KxngOzqY/maxresdefault.jpg','part':'الثالث','numbers':14,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ريداكان','url_image':'https://www.arabic-toons.com/images/anime/cat_1423740399.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PL63nh2ym1no_unRHouZ6cBc2tJ9sDYoLO','url_img':'https://i.ytimg.com/vi/LeItrzb29EU/sddefault.jpg','part':'الاول','numbers':51,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ماكس ستيل','url_image':'https://m.media-amazon.com/images/M/MV5BZjNjYTdhOTctMDFlMS00Mzk3LWIxNjktYzU1MGI2NjhjOTBhXkEyXkFqcGdeQXVyMjM5NDQzNTk@._V1_.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PL63nh2ym1no8LhHRk1egJ5jrkGdu66TM9','url_img':'https://i.ytimg.com/vi/-6b6uP97FZA/maxresdefault.jpg','part':'الاول','numbers':51,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'تينجاجو أسياد السبنجيتسوس','url_image':'https://upload.wikimedia.org/wikipedia/ar/7/70/%D9%86%D9%8A%D9%86%D8%AC%D8%A7%D8%BA%D9%88_%D9%83%D8%B1%D9%8A%D8%B3%D8%AA%D8%A7%D9%84%D9%8A%D8%B2.jpeg','fk_series_category':9}),
          [
           PartsModel.fromMap({'url':'PL7SSu93IxkAcQgAc9k09KUBgvDck3Splx','url_img':'https://www.brickfanatics.com/wp-content/uploads/LEGO-NINJAGO-Crystalized-poster-endgame-800x445.jpg','part':'الاول','numbers':52,'fk_parts_series':1}),
           PartsModel.fromMap({'url':'PL7SSu93IxkAdRZ_wHvI5zD1p5-UQLjqHr','url_img':'https://www.brickfanatics.com/wp-content/uploads/LEGO-NINJAGO-Crystalized-poster-endgame-800x445.jpg','part':'الثاني','numbers':52,'fk_parts_series':1}),
           PartsModel.fromMap({'url':'PL7SSu93IxkAeFHfqeWdFlKh9Ck82vK3mq','url_img':'https://www.brickfanatics.com/wp-content/uploads/LEGO-NINJAGO-Crystalized-poster-endgame-800x445.jpg','part':'الثالث','numbers':52,'fk_parts_series':1}),
           PartsModel.fromMap({'url':'PL7SSu93IxkAe1FxkChuNHioiSW35diE5h','url_img':'https://www.brickfanatics.com/wp-content/uploads/LEGO-NINJAGO-Crystalized-poster-endgame-800x445.jpg','part':'الرابع','numbers':52,'fk_parts_series':1}),
           PartsModel.fromMap({'url':'PL7SSu93IxkAeiW9w2jD7Ig5W_Skovaegy','url_img':'https://www.brickfanatics.com/wp-content/uploads/LEGO-NINJAGO-Crystalized-poster-endgame-800x445.jpg','part':'الخامس','numbers':52,'fk_parts_series':1}),
           PartsModel.fromMap({'url':'PL7SSu93IxkAcdwcaYQi87P1qrBPuK3G3A','url_img':'https://www.brickfanatics.com/wp-content/uploads/LEGO-NINJAGO-Crystalized-poster-endgame-800x445.jpg','part':'السادس','numbers':52,'fk_parts_series':1}),
           PartsModel.fromMap({'url':'PL7SSu93IxkAd4yOWMvKX3cI0dm7GFDEgH','url_img':'https://www.brickfanatics.com/wp-content/uploads/LEGO-NINJAGO-Crystalized-poster-endgame-800x445.jpg','part':'السابع','numbers':52,'fk_parts_series':1}),
           PartsModel.fromMap({'url':'PL7SSu93IxkAertoTio-edW2ogXTJYQloU','url_img':'https://www.brickfanatics.com/wp-content/uploads/LEGO-NINJAGO-Crystalized-poster-endgame-800x445.jpg','part':'الثامن','numbers':52,'fk_parts_series':1}),
           PartsModel.fromMap({'url':'PL7SSu93IxkAcWKEZdSg0fDcUfnABZVqzD','url_img':'https://www.brickfanatics.com/wp-content/uploads/LEGO-NINJAGO-Crystalized-poster-endgame-800x445.jpg','part':'التاسع','numbers':52,'fk_parts_series':1}),
           PartsModel.fromMap({'url':'PL7SSu93IxkAeGIt4TxWUzqJP32LKmltKI','url_img':'https://www.brickfanatics.com/wp-content/uploads/LEGO-NINJAGO-Crystalized-poster-endgame-800x445.jpg','part':'العاشر','numbers':52,'fk_parts_series':1}),
           PartsModel.fromMap({'url':'PL7SSu93IxkAdvvS1YnTrb0NjB3NvJdiIL','url_img':'https://www.brickfanatics.com/wp-content/uploads/LEGO-NINJAGO-Crystalized-poster-endgame-800x445.jpg','part':'الحادي عشر','numbers':52,'fk_parts_series':1}),
           PartsModel.fromMap({'url':'PL7SSu93IxkAfC5-FBx8fh9uiRF0YHrFuX','url_img':'https://www.brickfanatics.com/wp-content/uploads/LEGO-NINJAGO-Crystalized-poster-endgame-800x445.jpg','part':'الثاني عشر','numbers':52,'fk_parts_series':1}),
           PartsModel.fromMap({'url':'PL7SSu93IxkAdq1gBXVYJCeoeLhwBy_bm0','url_img':'https://www.brickfanatics.com/wp-content/uploads/LEGO-NINJAGO-Crystalized-poster-endgame-800x445.jpg','part':'الثالث عشر','numbers':52,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ستيفن البطل','url_image':'https://i1.sndcdn.com/artworks-000145845905-w367jf-t500x500.jpg','fk_series_category':6}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdvo35d0gpvGIsoEMkjaQG7','url_img':'https://filmoox.com/wp-content/uploads/2023/06/s1.jpg','part':'الاول','numbers':51,'fk_parts_series':1}),
            PartsModel.fromMap({'url':'PLo-MId4vImo38fRK8udFSTaXkbrD96RAD','url_img':'https://stardima.vip/old/uploads/thumbs/74679e1ea-1.jpg','part':'الثاني','numbers':21,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'فرقة الفرسان الثلاثه','url_image':'https://i1.sndcdn.com/artworks-000207375381-9f4t51-t500x500.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzNQM3v3NsKKFMWBuoR2LHfv','url_img':'https://i.ytimg.com/vi/vZWX-kdKwJE/hq720.jpg','part':'الاول','numbers':51,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مايا رحلة الأحلام','url_image':'https://www.kids.almo7eb.com/upload/2016/07/Maya_Cartoon.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzOc5yaLAEJs8l-WcD4BalQo','url_img':'https://i.ytimg.com/vi/vZWX-kdKwJE/hq720.jpg','part':'الاول','numbers':27,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'في قديم الزمان','url_image':'https://media0043.elcinema.com/uploads/_320x_80f6f8a195442faa3243272a2eed4b2112f4b3912ec5d3c412430c579e7e9d5c.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzMspOqUultCId0Gt_G3sDOs','url_img':'https://i.ytimg.com/vi/u1un1RRTtx0/maxresdefault.jpg','part':'الاول','numbers':4,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'زورو فارس بعباءه سوداء','url_image':'https://upload.wikimedia.org/wikipedia/ar/7/73/The_New_Adventures_of_Zorro_%281997_TV_series%29_cover.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzNLH11OlDumvMbP2SrWdfl_','url_img':'https://image.tmdb.org/t/p/original/iAToMi1ztT8KqNFuY7IkZRG0GUt.jpg','part':'الاول','numbers':26,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل الفتى البائس','url_image':'https://i.ytimg.com/vi/DeF5-YyrIUg/hqdefault.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdr6GXhdbAcgdwHOezSY33q','url_img':'https://i.ytimg.com/vi/DeF5-YyrIUg/hqdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الكبتن ثابت','url_image':'https://c-fa.cdn.smule.com/rs-s78/arr/37/9a/c562d87c-ade1-4767-9058-3e3e5399e4f0.jpg','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzMHJLlfMmPLyPhkiASJCtG1','url_img':'https://c-fa.cdn.smule.com/rs-s78/arr/37/9a/c562d87c-ade1-4767-9058-3e3e5399e4f0.jpg','part':'الاول','numbers':39,'fk_parts_series':1}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'فرسان الارض','url_image':'https://upload.wikimedia.org/wikipedia/ar/4/43/%D9%81%D8%B1%D8%B3%D8%A7%D9%86_%D8%A7%D9%84%D8%A3%D8%B1%D8%B6.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzMHJLlfMmPLyPhkiASJCtG1','url_img':'https://lh5.googleusercontent.com/proxy/LIuq2M4wuW526BVFtewro0Rk-cGhBcVOKvEHUL81GupcV8TkQaIvUnEFlJ54tJ_jqjBfkF5YVQ','part':'الاول','numbers':26,'fk_parts_series':1}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات سميد','url_image':'https://www.alq8dvd.com/image/cache/ACS-106-500x500.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzP9tVlF9PK9w0eobiOE7RQ9','url_img':'https://i.ytimg.com/vi/snhlND9ghKU/hqdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل أحلى الأيام','url_image':'https://media0043.elcinema.com/uploads/_315x420_7b495d5a3d5491e8b55413767fc8ffe554878033cbf536f69ba5e691c53a73e4.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLz-kgRVffeSExfbzVC2B93ddgn2WvuXfH','url_img':'https://i.ytimg.com/vi/2vgRjwL8hRM/hqdefault.jpg','part':'الاول','numbers':52,'fk_parts_series':0}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات الكلب دنكي','url_image':'https://www.arabic-toons.com/images/anime/cat_1463406098.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzORzojMHrdBQCcPmHEhgzG9','url_img':'https://i.ytimg.com/vi/Xl0xT5hM23o/maxresdefault.jpg','part':'الاول','numbers':30,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الضربة الصاعقة','url_image':'https://i.pinimg.com/736x/c7/0f/39/c70f39a045c3ef9a1a1a7132a1c488dd.jpg','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzNeNcqoKLLWAAjvz87NEQnQ','url_img':'https://i.pinimg.com/736x/c7/0f/39/c70f39a045c3ef9a1a1a7132a1c488dd.jpg','part':'الاول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'بيت الصيصان','url_image':'https://i.ytimg.com/vi/tCHfNi3MWb8/maxresdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzNeKbbXX4-Zq7mD17IX1-nU','url_img':'https://i.ytimg.com/vi/Ff8BOEaV9Os/maxresdefault.jpg','part':'الاول','numbers':25,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات بيبي فوك','url_image':'https://upload.wikimedia.org/wikipedia/ar/a/ac/%D9%85%D8%BA%D8%A7%D9%85%D8%B1%D8%A7%D8%AA_%D8%A8%D9%8A%D8%A8%D9%8A_%D9%81%D9%88%D9%83.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzOD2f-LIp28CWk0Fz4yzyVP','url_img':'https://s1.dmcdn.net/v/QDhcS1Vb3A5bNYdSk/x720','part':'الاول','numbers':16,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'حكيم الأقزام','url_image':'https://upload.wikimedia.org/wikipedia/ar/a/a4/%D8%AD%D9%83%D9%8A%D9%85_%D8%A7%D9%84%D8%A3%D9%82%D8%B2%D8%A7%D9%85.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAfmGnan_qmimzXaprW1C4KX','url_img':'https://image.tmdb.org/t/p/original/mPQeQyAzQWYlM07j2Bp3JWrOhef.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل جولي الزهرة البرية','url_image':'https://i.pinimg.com/736x/1e/b3/bb/1eb3bb98aa069ff4339a564330098f80.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAfeEErvXZmKmp6E1s0Zg1HP','url_img':'https://image.tmdb.org/t/p/w780/lpGx3ldDIcdSX75yyMh6DIxLRBB.jpg','part':'الاول','numbers':13,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل ويندي','url_image':'https://www.kids.almo7eb.com/thumbs/2016/07/1913766271_99.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzM5UGbMZyTL2bqXlGKQweym','url_img':'https://i.ytimg.com/vi/BjxWR4QEcUU/hq720.jpg','part':'الاول','numbers':6,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل الهداف','url_image':'https://upload.wikimedia.org/wikipedia/ar/thumb/9/9f/%D8%A7%D9%84%D9%80%D9%87%D8%AF%D8%A7%D9%81.jpg/248px-%D8%A7%D9%84%D9%80%D9%87%D8%AF%D8%A7%D9%81.jpg','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzPUfN8kNlDyfH7doEcudJT5','url_img':'https://i.ytimg.com/vi/WCrx1K3BNag/hqdefault.jpg','part':'الاول','numbers':27,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون التوأمان','url_image':'https://upload.wikimedia.org/wikipedia/ar/9/98/%D8%A7%D9%84%D8%AA%D9%88%D8%A3%D9%85%D8%A7%D9%86.png','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdyjcqk0QnT1R0vNqzXLEx_','url_img':'https://i.ytimg.com/vi/m0RXzkKFFcQ/maxresdefault.jpg','part':'الاول','numbers':65,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون بابار فيل','url_image':'https://egydead.space/wp-content/uploads/2018/09/%D9%83%D8%B1%D8%AA%D9%88%D9%86-%D8%A8%D8%A7%D8%A8%D8%A7%D8%B1-%D9%88%D9%85%D8%BA%D8%A7%D9%85%D8%B1%D8%A7%D8%AA-%D8%A8%D8%A7%D8%AF%D9%88-%D9%85%D8%AF%D8%A8%D9%84%D8%AC-%D8%A7%D9%88%D9%86-%D9%84%D8%A7%D9%8A%D9%86.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzPECW22YGP0ImoAJsSlcdkc','url_img':'https://i.ytimg.com/vi/BwRtzDVS84U/maxresdefault.jpg','part':'الاول','numbers':40,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أخي العزيز','url_image':'https://media0043.elcinema.com/uploads/_315x420_a6bb72e069d2bd210c2780e397e2d24e1f6ac4baa96dfaa81e03801d6d0e8b18.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdVAWW3qyFMaTO3PiM5BO22','url_img':'https://i.ytimg.com/vi/OoxLV7aWIA0/hq720.jpg','part':'الاول','numbers':40,'fk_parts_series':0}),
          ]
      ),


      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الفتى النبيل','url_image':'https://upload.wikimedia.org/wikipedia/ar/7/7f/%D8%A7%D9%84%D9%81%D8%AA%D9%89_%D8%A7%D9%84%D9%86%D8%A8%D9%8A%D9%84.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAd7w1IfUp8M_guQaW-HvhUB','url_img':'https://i.ytimg.com/vi/_nPnvm7YZ8Y/maxresdefault.jpg','part':'الاول','numbers':44,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون بسمه وعبده','url_image':'https://media0043.elcinema.com/uploads/_315x420_e00607064b3a9e949c8c62f16fc73748ac0978db4a6f28625ebc05ea58403617.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdy3kWp0XHMwfxItRY1zSP-','url_img':'https://i.ytimg.com/vi/HsFSW4gVhd8/sddefault.jpg','part':'الاول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات حنين','url_image':'https://pm1.aminoapps.com/8354/148ebc4a1b8462b26b7d15c52f55fdf2efab201er1-1199-1135v2_00.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzMnf9AeyBYnkKyHOAU-up_s','url_img':'https://i.ytimg.com/vi/r9-R8tlcyes/maxresdefault.jpg','part':'الاول','numbers':38,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'شما في البراري','url_image':'https://admango.cdn.mangomolo.com/analytics/uploads/71/61f1d0ce0c.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAfJb-MlmvaG6k8SXs76CX2g','url_img':'https://i.ytimg.com/vi/HHTRjNywUAc/maxresdefault.jpg','part':'الاول','numbers':100,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون أسرار ليلى','url_image':'https://upload.wikimedia.org/wikipedia/ar/3/3c/%D8%A7%D8%B3%D8%B1%D8%A7%D8%B1_%D9%84%D9%8A%D9%84%D9%89.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzNOlpviisD54Ync8p7l8KDB','url_img':'https://i.ytimg.com/vi/Cqt12wVmqA8/mqdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون نحول بشار','url_image':'https://www.q8dvd.com/site/images/movie/26392.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzM_VDFjNU9LEpEMPmOWZMq7','url_img':'https://i.ytimg.com/vi/GoOgQZAqBDQ/hqdefault.jpg','part':'الاول','numbers':90,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
        db,
        SeriesModel.fromMap({'name':'الدببه الطيبون','url_image':'https://www.alq8dvd.com/image/cache/ACS-84-500x500.jpg','fk_series_category':4}),
        [
          PartsModel.fromMap({'url':'PLy4PR9qtbxzOSAYYxdJocXDLuI7cEiG18','url_img':'https://kidscreen.com/wp/wp-content/uploads/2011/07/CareBearsTV.jpg','part':'الاول','numbers':11,'fk_parts_series':0}),
        ]
    ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'لولو وطبوش','url_image':'https://upload.wikimedia.org/wikipedia/ar/2/2d/The_Little_Lulu_Show_poster.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzND9SflqoXDISNapXOlQgyV','url_img':'https://i.ytimg.com/vi/GNtNmIfhHXw/sddefault.jpg','part':'الأول','numbers':8,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مدينة الصفصاف','url_image':'https://image.winudf.com/v2/image/Y29tLmNhcnRvb253aWxsb3djaXR5X3NjcmVlbl81XzE1MjgyMzY5MjdfMDg2/screen-5.jpg?fakeurl=1&type=.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzOyEN1ogVnMtC8sEE0GD9k9','url_img':'https://i.ytimg.com/vi/tRoZP_CzXCQ/maxresdefault.jpg','part':'الأول','numbers':27,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سفينة الأصدقاء','url_image':'https://upload.wikimedia.org/wikipedia/ar/2/20/%D8%B3%D9%81%D9%8A%D9%86%D8%A9_%D8%A7%D9%84%D8%A3%D8%B5%D8%AF%D9%82%D8%A7%D8%A1.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzPfoNGsZ6CP-mVKKUAhnO3-','url_img':'https://i.ytimg.com/vi/8YxXc4DDHpM/hqdefault.jpg','part':'الأول','numbers':27,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'قرية التوت','url_image':'https://i.ytimg.com/vi/DNFBObrpKqg/sddefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzN-yLTVRibkotskbVpdQkBN','url_img':'https://i.ytimg.com/vi/DNFBObrpKqg/sddefault.jpg','part':'الأول','numbers':46,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'حكايات لاتنسى','url_image':'https://media0043.elcinema.com/uploads/_315x420_c24fabd479f862738f3100c52285aa9bb28d668c088a2f78c5a08846a0179ec3.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PLw8CHB3KMZt1XzUvSU7OwDLL7bkUql2Ic','url_img':'https://i.ytimg.com/vi/czHhCd9AmeY/hqdefault.jpg','part':'الأول','numbers':86,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'فلة والأقزام','url_image':'https://wordss.cc/wp-content/uploads/2018/07/3372.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLy4PR9qtbxzMrhuMhKH5YeOVSjvEFNbbV','url_img':'https://wordss.cc/wp-content/uploads/2018/07/3372.jpg','part':'الأول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مدينة النخيل','url_image':'https://admango.cdn.mangomolo.com/analytics/uploads/71/61f1c14aa7.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLRGfp0oxQdORXdfMJTfWb54MC1wlGsXEG','url_img':'https://cdn.sotor.com/thumbs/fit630x300/25115/1575889254/%D9%85%D8%B9%D9%84%D9%88%D9%85%D8%A7%D8%AA_%D8%B9%D9%86_%D9%83%D8%B1%D8%AA%D9%88%D9%86_%D9%85%D8%AF%D9%8A%D9%86%D8%A9_%D8%A7%D9%84%D9%86%D8%AE%D9%8A%D9%84.jpg','part':'الأول','numbers':30,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'يولاندا','url_image':'https://www.tvtime.com/_next/image?url=https%3A%2F%2Fartworks.thetvdb.com%2Fbanners%2Fposters%2F322248-1.jpg&w=640&q=75','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLRGfp0oxQdOSXh5JRkY3eg9w5Syi_sfT7','url_img':'https://i.ytimg.com/vi/SfcHszjFZ_o/hqdefault.jpg','part':'الأول','numbers':4,'fk_parts_series':0}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'تعلم رسم الكرتون','url_image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRk37nv15e5HWZtEA1xPge4ENPbMgKvDTonyaTFNxewNKG0v2PSI9iRj75qDk4hS3-NgUg&usqp=CAU','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PLwXTrQ2dK9OoPzlMiO0_N8iCMeHyb3xNS','url_img':'https://thewriteress.com/wp-content/uploads/2022/12/Best-websites-for-learning-how-to-draw-anime-online.jpg','part':'الأول','numbers':8,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ميكي ماوس','url_image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR7M6zP7s93z8ynR2L1xVrm2gRp3gO5Jo1gESSdEij9Ow&s','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdOIgUHz_3J7x2QuR1YUNI1','url_img':'https://media.filfan.com/NewsPics/FilfanNew/large/208771_0.jpg','part':'الأول','numbers':30,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ميكي ماوس دار الفأر','url_image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTIK_52F8bbnv522rMOgA_b-UJ_aGRCcs9dc7jj0A73Yg&s','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAcqoRF_wAyelpNGIhfuFnbX','url_img':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSiCb2YZYrJOdPB1YzkIuPCDSh1cel-XbdNdDHwDixk2Q&s','part':'الأول','numbers':20,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'نادي ميكي ماوس','url_image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSDVr86t3ci0PqNj574GxX4nf1IY18JuxrPXbX3nEuRAg&s','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLGTyP0tgOee6m5ZKov8ahKZVOPmQRW-UO','url_img':'https://i.ytimg.com/vi/vAA_2ssMzH8/hqdefault.jpg','part':'الأول','numbers':55,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
        db,
        SeriesModel.fromMap({'name':'باكوجان','url_image':'https://assets-prd.ignimgs.com/2022/05/31/bakuganbattleb-1654033951327.jpg?width=300&crop=1%3A1%2Csmart&auto=webp','fk_series_category':1}),
        [
          PartsModel.fromMap({'url':'PL5JfO9T9cEPR6moEGtux9SahIKzAYxPTc','url_img':'https://i.ytimg.com/vi/ZzjLjvzcIh8/hqdefault.jpg','part':'الأول','numbers':51,'fk_parts_series':0}),
        ]
    ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سوبر سونيك سبنر','url_image':'https://i.ytimg.com/vi/HSCZDRUetls/maxresdefault.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PLSeQLE5HRG7B9998EbXkEdXnBR4n-JVXU','url_img':'https://i1.sndcdn.com/artworks-000112920957-fgj29h-t500x500.jpg','part':'الأول','numbers':22,'fk_parts_series':0}),
          ]
      ),
      // await createSeries(
      //     db,
      //     SeriesModel.fromMap({'name':' سونيك يوم','url_image':'https://i.ytimg.com/vi/QVADK-Y3F10/hq720.jpg','fk_series_category':3}),
      //     [
      //       PartsModel.fromMap({'url':'PL-FLNHKrw1UpN-rGFRwHG-v5dGSX1fh_T','url_img':'https://www.saudigamer.com/tachyon/sites/6/2021/05/Sonic-Team-scaled.jpg?resize=1366%2C685&crop_strategy=smart&quality=60','part':'الثاني','numbers':28,'fk_parts_series':0}),
      //     ]
      // ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':' مغامرة هيفي كروكيت','url_image':'https://i.ytimg.com/vi/nVGo3ndjRvg/hqdefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL6116619FE28CA27E','url_img':'https://i.ytimg.com/vi/7ugk5zFeyX4/hqdefault.jpg','part':'الاول','numbers':14,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':' مسلسل مونتانا','url_image':'https://upload.wikimedia.org/wikipedia/ar/b/b8/%D9%85%D9%88%D9%86%D8%AA%D8%A7%D9%86%D8%A7_%28%D9%85%D8%B3%D9%84%D8%B3%D9%84_%D9%83%D8%B1%D8%AA%D9%88%D9%86%D9%8A%29.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAeh1ZHsS6IOqBv8mFzsSTwG','url_img':'https://i.ytimg.com/vi/WqJj6Ayy0BM/sddefault.jpg','part':'الاول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':' سيف الصاعقه القرصان الأسود','url_image':'https://images2.imgbox.com/7f/a5/EBUgFtuZ_o.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLv6dUcpNdvpk28DiTOFrjL9OgfyMuc5lp','url_img':'https://www.arteenz.com/files/image/hqdefault_22360.jpg','part':'الاول','numbers':25,'fk_parts_series':0}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':' يوغي يو','url_image':'https://img.downet.net/uploads/Jp7rT.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLGZTg94hdkk34ZGOmhF2yDfDby6de2W1a','url_img':'https://i.ytimg.com/vi/Opy4SMgfb7c/maxresdefault.jpg','part':'الاول','numbers':31,'fk_parts_series':0}),
            //Pats many
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الرحاله الصغيره','url_image':'https://media0043.elcinema.com/uploads/_315x420_a3e63d5d1ea800c6a9ac3944e3d4450f7731a020aa2e1e635f2b8fcd4b417f5b.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAfzWNVXXf8Cb5bU7pUvCt_l','url_img':'https://pbs.twimg.com/media/EAma2MzXYAAwHRe.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),

          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'المعركه الحاسمه','url_image':'https://www.arabic-toons.com/images/anime/cat_1432974737.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAfRV28Fs6bHe3PE-sbAn4NN','url_img':'https://i.ytimg.com/vi/bHQnmuPD3B0/hqdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),

          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مخيم الكشافه','url_image':'https://upload.wikimedia.org/wikipedia/ar/a/a9/%D9%85%D8%AE%D9%8A%D9%85_%D8%A7%D9%84%D9%83%D8%B4%D8%A7%D9%81%D8%A9.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLoqqqbUeVfnPfohtfk98ICmCdAm9oXr6F','url_img':'https://upload.wikimedia.org/wikipedia/ar/a/a9/%D9%85%D8%AE%D9%8A%D9%85_%D8%A7%D9%84%D9%83%D8%B4%D8%A7%D9%81%D8%A9.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),

          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'المفتش فابر','url_image':'https://www.arabic-toons.com/images/anime/cat_1460289611.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLHeUuT1fAXPTtYwzagqsi5jGGsT1hASTU','url_img':'https://i.ytimg.com/vi/u5L44-Yt6Ls/hqdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),

          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون العائلة السعيدة','url_image':'https://upload.wikimedia.org/wikipedia/ar/0/02/%D8%A7%D9%84%D8%B9%D8%A7%D8%A6%D9%84%D8%A9_%D8%A7%D9%84%D8%B3%D8%B9%D9%8A%D8%AF%D8%A9.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL9oPCDCpafU1XIiCjWRZsiBNVpKDRWBK_','url_img':'https://i.ytimg.com/vi/QbhUMDxAANQ/hqdefault.jpg','part':'الاول','numbers':16,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL9oPCDCpafU1xKzRngALKqVIxJJWNA-Vt','url_img':'https://www.arteenz.com/files/image/hqdefault_22360.jpg','part':'الثاني','numbers':10,'fk_parts_series':0}),

          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون سلاش','url_image':'https://www.kids.almo7eb.com/thumbs/2016/05/1160777010_0123265488.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdosWg4zlia-4KNSsgaLWeO','url_img':'https://i.ytimg.com/vi/QEyPR2XmbsA/sddefault.jpg','part':'الاول','numbers':20,'fk_parts_series':0}),

          ]
      ),


      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كاليميرون وفاليريانو','url_image':'https://i.ytimg.com/vi/jvzPjhiU0dI/maxresdefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAeFA1Ud80DUCVV0hXgKtoFU','url_img':'https://i.ytimg.com/vi/jvzPjhiU0dI/maxresdefault.jpg','part':'الاول','numbers':30,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL7SSu93IxkAf_1xJry40VsiaZTlRGyT2E','url_img':'https://i.ytimg.com/vi/brhV9eqQMtw/maxresdefault.jpg','part':'الثاني','numbers':16,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'يانشو الظريف','url_image':'https://media0043.elcinema.com/uploads/_315x420_33c73915bcbd497987ba01585b7e4f61aa8bc883660d0e730b21753fa4a192a0.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLuKkhGgap14DhL9vO5p2cb91SHCxQmdjA','url_img':'https://i.ytimg.com/vi/fvIXRnKr5Q0/sddefault.jpg','part':'الاول','numbers':30,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'رحلة العجائب','url_image':'https://i.ytimg.com/vi/ckpCqjbUQjE/hqdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLuKkhGgap14Bq8mjnpvWNMx6O6wnVwlqr','url_img':'https://www.arteenz.com/files/image/hqdefault_22876.jpg','part':'الاول','numbers':54,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'نبية وصالح','url_image':'https://media0043.elcinema.com/uploads/_315x420_e2b7b53a729b2ab808df31bbf4759f7fa8971ab5e79ce586837af5175941284b.jpg','fk_series_category':10}),
          [
            PartsModel.fromMap({'url':'PLuKkhGgap14CBpCv6m6N_M1BlkKRY94PJ','url_img':'https://www.arteenz.com/files/image/hqdefault_12935.jpg','part':'الاول','numbers':74,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سوار العسل','url_image':'https://lh3.googleusercontent.com/iQeC9RUbWFyDwmURS-WyAMskSy7yZccKieoQ2x0iBG2Ov4dcUCVSiIGQ2fZBPVu4d34','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLvWG52NCXaoHnPqiNsBE1J8rn1rjuNYvQ','url_img':'https://i.ytimg.com/vi/444FAPytKo0/maxresdefault.jpg','part':'الاول','numbers':28,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'تعلم وأرسم عالمك','url_image':'https://i.pinimg.com/236x/ec/b1/18/ecb118a5cf7b26d2a0159c81760aa789.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLkGo6fdZrVMj82EVEuzXoFjNuESr0J7ci','url_img':'https://modo3.com/thumbs/fit630x300/83521/1479731536/%D8%AA%D8%B9%D9%84%D9%8A%D9%85_%D8%B1%D8%B3%D9%85_%D8%A7%D9%84%D8%A3%D9%86%D9%85%D9%8A.jpg','part':'الاول','numbers':19,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أوجي والمزعجون','url_image':'https://media0043.elcinema.com/uploads/_320x_25ab8b0495d11d3b824b52cecd4deb5409f7ea8089eb44d81c0a510ee840cae2.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL1UtBMVM6AzAm7UmLQJcnrQULsp_skpWW','url_img':'https://i.ytimg.com/vi/jsqERThm8Y4/maxresdefault.jpg','part':'الاول','numbers':216,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أميرة النمل','url_image':'https://newsar.cgtn.com/n/BfIcA-DAA-HcA/BEebBcA.jpg','fk_series_category':6}),
          [
            PartsModel.fromMap({'url':'PLhWube4qWn1xBkh-7oZDIAjJVbDUpFKnL','url_img':'https://newsar.cgtn.com/n/BfIcA-DAA-HcA/BEebBcA.jpg','part':'الاول','numbers':50,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'النملة فيردي','url_image':'https://i1.sndcdn.com/artworks-000132772445-bqa0mw-t500x500.jpg','fk_series_category':10}),
          [
            PartsModel.fromMap({'url':'PLD6ztHlgIcG7hvGYSYI-dW8vRtYrti_wy','url_img':'https://i.ytimg.com/vi/bom6KuK8iVY/sddefault.jpg','part':'الاول','numbers':17,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الغواصه الزرقاء','url_image':'https://upload.wikimedia.org/wikipedia/ar/7/77/%D8%A7%D9%84%D8%BA%D9%88%D8%A7%D8%B5%D8%A9_%D8%A7%D9%84%D8%B2%D8%B1%D9%82%D8%A7%D8%A1.jpg','fk_series_category':10}),
          [
            PartsModel.fromMap({'url':'PLiIxf_J-Pv58evNjkDS9eWEi2xwMk-42o','url_img':'https://arabiccartoon.org/wp-content/uploads/2022/05/%D8%A7%D9%84%D8%BA%D9%88%D8%A7%D8%B5%D8%A9-%D8%A7%D9%84%D8%B2%D8%B1%D9%82%D8%A7%D8%A1.jpg','part':'الاول','numbers':27,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات لاكي لوك','url_image':'https://www.arabic-toons.com/images/anime/film_24618.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLd_8dwWbSG0sy5MgxygF3s8K8BCo6jxx_','url_img':'https://i.ytimg.com/vi/OdfDZl4Z9UU/hqdefault.jpg','part':'الاول','numbers':49,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'حكايات كرتون','url_image':'https://pm1.aminoapps.com/6877/f509fec5e1d13c0c3be5e16f3cd503be345b4881r1-1080-1079v2_hq.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PLnRTynReMcZxxhW6yDoKMqvhOjDTk6e4O','url_img':'https://i.ytimg.com/vi/7i3lTm70Pj8/maxresdefault.jpg','part':'الاول','numbers':9,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'بيرين','url_image':'https://upload.wikimedia.org/wikipedia/ar/9/90/%D9%82%D8%B5%D8%A9_%D8%A8%D9%8A%D8%B1%D9%8A%D9%86.JPG','fk_series_category':10}),
          [
            PartsModel.fromMap({'url':'PLLwjNsSz9xNmbTh0haOQUvlGBzQMSGXp1','url_img':'https://stardima.vip/watch/wp-content/uploads/2021/12/72c5b8646-1.jpg','part':'الاول','numbers':38,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'عقلة الأصبع','url_image':'https://hamsmagazine.wordpress.com/wp-content/uploads/2019/06/d987d986d98ad8afd98a-1.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PLsY_lUM1298CHRv535-KIjSJqv99rLGvA','url_img':'https://images.alwatanvoice.com/news/large/9998806217.jpg','part':'الاول','numbers':20,'fk_parts_series':0}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'نصف بطل','url_image':'https://i1.sndcdn.com/artworks-000044078267-buxfow-t500x500.jpg','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PLxI4FwRLmVpTx1RMEg1oTUnzHlneo088C','url_img':'https://s2.dmcdn.net/v/U9IFD1Y_exUE6HtgA/x1080','part':'الاول','numbers':50,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'دون كيشوت','url_image':'https://i1.sndcdn.com/artworks-000636699259-bvw9ta-t500x500.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLquRb3MvXO6Ai3iSxtt3GLyrN71vc9Fax','url_img':'https://majalatalfiniq.com/mag/wp-content/uploads/2022/11/%D8%AF%D9%88%D9%86-%D9%83%D9%8A%D8%B4%D9%88%D8%AA2.jpg','part':'الاول','numbers':39,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أبطال كره قدم الشارع','url_image':'https://yt3.googleusercontent.com/ytc/AIdro_mS7_S_MhY5NCbqaHI18WBezk7EAeSvMZoxK26nLXABKM0=s900-c-k-c0x00ffffff-no-rj','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PLB2nWOpaTrqs5rnkHYLHYAlvsNuGgsPIN','url_img':'https://i.ytimg.com/vi/g9a0aggftPI/maxresdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PLB2nWOpaTrqsVaW3hTpNaINHevOt1f64c','url_img':'https://i.ytimg.com/vi/vSVWlXTfHv4/mqdefault.jpg','part':'الثاني','numbers':21,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مهووس النظافه','url_image':'https://i.ytimg.com/vi/VuNXQmvEtaw/maxresdefault.jpg','fk_series_category':6}),
          [
            PartsModel.fromMap({'url':'PLbhWmmaYv-z4KIv4a62xfdLzlI5q5pF8K','url_img':'https://i.ytimg.com/vi/D8BwLKg3g4w/maxresdefault.jpg','part':'الاول','numbers':12,'fk_parts_series':0}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أروع جواسيس','url_image':'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEifq8j3o66yyKQyn1ps3HcDZgBpHheJaREtleQQraOgI65w92bSLmzFuOIR59xvjPP8pskywu0SPHyqLVxEflCFcyCuRf2fzkElU4QV0dzmBgOXPgsIEpd6sXis9bp1FrA7kPhAAUmV-g/s1600/The+Amazing+Spiez+arabic+cartoon.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLXwPt4iB8JVNRWC4aF7Qe96w5i1Sc6QWl','url_img':'https://i.ytimg.com/vi/anT4wh-fDjQ/maxresdefault.jpg','part':'الاول','numbers':24,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PLZERCsjZBsyIKkDqgVVwJh0LgTPdgh8_P','url_img':'https://i.ytimg.com/vi/OvV99234AFI/hqdefault.jpg','part':'الثاني','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'بي باتل بيرست','url_image':'https://www.kids.almo7eb.com/thumbs/2023/01/151368043_BeyBattle_Burst_Rise1.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdg_3HxpNgT77mq0oOWAJab','url_img':'https://upload.wikimedia.org/wikipedia/ar/3/38/%D8%A8%D9%8A_%D8%A8%D8%A7%D8%AA%D9%84_%D8%A8%D8%B1%D8%B3%D8%AA.jpg','part':'الاول','numbers':51,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'بي باتل بيرست إيفولوشن','url_image':'https://i.pinimg.com/474x/f2/93/79/f29379c8eda3d39e6e474d8005767463.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAc4xvvbGYkgoCZn3R6EPK5O','url_img':'https://pm1.aminoapps.com/7605/4b07e551a37c1834d7d1e0143e4a987db93a91bcr1-1280-440v2_hq.jpg','part':'الاول','numbers':51,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'بي باتل بيرست تيربو','url_image':'https://www.kids.almo7eb.com/thumbs/2022/04/971742902_BeyBattle_Burst_Turbo.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdB9AS2giRrE86M-ECbkH0r','url_img':'https://i.pinimg.com/736x/85/24/4b/85244bcfd5496a4b366cd22a5ae409c7.jpg','part':'الاول','numbers':51,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'بي باتل بيرست رايز','url_image':'https://www.kids.almo7eb.com/thumbs/2023/01/151368043_BeyBattle_Burst_Rise1.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdi-oxWIYI2_IHIpzcjee9b','url_img':'https://i.ytimg.com/vi/AdSazVlGBpw/maxresdefault.jpg','part':'الاول','numbers':13,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL7SSu93IxkAdwdHB7DTSFTaaSg8dWw7y2','url_img':'https://toypro.net/wp-content/uploads/2021/04/BBB-Banner-1920x600-px-1-1536x480.jpg','part':'الثاني','numbers':13,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أبطال ليوكو','url_image':'https://www.arabic-toons.com/images/anime/cat_1539498051.jpg','fk_series_category':10}),
          [
            PartsModel.fromMap({'url':'PL2Qt5LFt3YGysdvFyok1GkLiB7geVLXmq','url_img':'https://i.ytimg.com/vi/yaQ1dgDMzEE/maxresdefault.jpg','part':'الاول','numbers':96,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أبطال ليوكو المتطورون','url_image':'https://images2.imgbox.com/56/e6/8ej9yV57_o.png','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAfwyqgYpItyqy7hNWQD_YQR','url_img':'https://i.pinimg.com/originals/b8/e4/b9/b8e4b9ceb380f7363673850b45c1ac51.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات الأطياف الثلاثة','url_image':'https://i.ytimg.com/vi/qI7v73JbyzY/maxresdefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLeCz53u2Vk4Duk9nXi-PrdTdcXbc5ZP-W','url_img':'https://i.ytimg.com/vi/eKIEvDA3Zfo/sddefault.jpg','part':'الاول','numbers':10,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كريس كولورادو','url_image':'https://upload.wikimedia.org/wikipedia/en/9/97/Chris_colorado_poster.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAfoRBpxA_COu4ZoRoQY-ZKy','url_img':'https://www.programme-tv.net/imgre/fit/~2~collection~fef040bb56cfd5257.jpg/1160x500/crop-from/top/quality/80/chris-colorado.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'عبقر ومبدع','url_image':'https://i.ytimg.com/vi/LZ2Se572nsU/mqdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLeCz53u2Vk4C7wb7xhLRIsR8qhbkwL3fV','url_img':'https://i.ytimg.com/vi/LZ2Se572nsU/mqdefault.jpg','part':'الاول','numbers':14,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون تالي','url_image':'https://i.ytimg.com/vi/udj7DiubeJk/maxresdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLeCz53u2Vk4D9lbGojOh5nD91cqvqjNEk','url_img':'https://i.ytimg.com/vi/udj7DiubeJk/maxresdefault.jpg','part':'الاول','numbers':14,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون تماسيح النجده','url_image':'https://i.ytimg.com/vi/pIha4JvRiXY/maxresdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLeCz53u2Vk4CAQZy6kayWWrjuvO8W4Vxg','url_img':'https://i.ytimg.com/vi/pIha4JvRiXY/maxresdefault.jpg','part':'الاول','numbers':14,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون الصغيريين','url_image':'https://media.s-bol.com/NQ0OzlDyWvv/838x1200.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLeCz53u2Vk4AUvEzhp9yMdAZIJMxJuDC9','url_img':'https://i.ytimg.com/vi/L3O_ozxCWRk/maxresdefault.jpg','part':'الاول','numbers':14,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون هنري الجائع','url_image':'https://stardima.vip/watch/wp-content/uploads/2021/12/95cccb241-1-185x278.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLeCz53u2Vk4DPVkdQZFEqXbhw54XPM8VL','url_img':'https://i.ytimg.com/vi/udj7DiubeJk/maxresdefault.jpg','part':'الاول','numbers':14,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون بيبي كشف البطاقات','url_image':'https://i.ytimg.com/vi/CkainkumLhk/hq720.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLeCz53u2Vk4BiZ1lnOnTdGxxmN-AO8SZu','url_img':'https://i.ytimg.com/vi/CkainkumLhk/hq720.jpg','part':'الاول','numbers':14,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الدوريه السريه','url_image':'https://i.ytimg.com/vi/vsjtsXqy9d0/sddefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLD6ztHlgIcG6WKbarr4H6IROTclat4hfJ','url_img':'https://i.ytimg.com/vi/vsjtsXqy9d0/sddefault.jpg','part':'الاول','numbers':20,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'المحاربون','url_image':'https://i.ytimg.com/vi/HoGDwHwKKPQ/mqdefault.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLD6ztHlgIcG6PAEUK6g-a1ND942YyfAcQ','url_img':'https://i.ytimg.com/vi/HoGDwHwKKPQ/mqdefault.jpg','part':'الاول','numbers':15,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'قصص غابره','url_image':'https://image.alkawthartv.ir/image/original/2018/11/16/636779679032354628.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PL921qE6zItpyp29lSYAnSJSW88RyG5ew9','url_img':'https://image.alkawthartv.ir/image/original/2018/11/16/636779679032354628.jpg','part':'الاول','numbers':8,'fk_parts_series':0}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الوميض الأزرق','url_image':'https://i.ytimg.com/vi/Ji5nIMqhNHQ/hqdefault.jpg','fk_series_category':10}),
          [
            PartsModel.fromMap({'url':'PLv6dUcpNdvpnaDKausHsyhuzup7CP-w3g','url_img':'https://i.ytimg.com/vi/RSuvakeLRHA/hqdefault.jpg','part':'الاول','numbers':37,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'راسكال','url_image':'https://img.downet.net/uploads/BDoCg.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLFbC5zl2ZNqRyXVcKCMy3TfWS1jWm7qGa','url_img':'https://i.ytimg.com/vi/jWe_8crhR-A/maxresdefault.jpg','part':'الاول','numbers':59,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'قصص ماما بسبس','url_image':'https://i.ytimg.com/vi/savsRzzpDvg/hqdefault.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdJrJ-EhkWMp4lzF5MvMfZ5','url_img':'https://i.ytimg.com/vi/savsRzzpDvg/hqdefault.jpg','part':'الاول','numbers':244,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'حكايات أمي - للأطفال','url_image':'https://i.ytimg.com/vi/JZ-rcISwLX8/maxresdefault.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PLVGPL8ZdiXLSs0dvsyHjUD-36TWa_MT3q','url_img':'https://i.ytimg.com/vi/JZ-rcISwLX8/maxresdefault.jpg','part':'الاول','numbers':9,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ساسوكي','url_image':'https://upload.wikimedia.org/wikipedia/ar/1/18/%D9%85%D8%BA%D8%A7%D9%85%D8%B1%D8%A7%D8%AA_%D8%B3%D8%A7%D8%B3%D9%88%D9%83%D9%8A.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLUZkLu-k1FyxhkppeLBxLl2ZA1RZ1Pztx','url_img':'https://s1.dmcdn.net/v/UWttA1Zi4ScJdZ5J9/x1080','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'من أجل البقاء مترجم','url_image':'https://upload.wikimedia.org/wikipedia/ar/a/af/Uninhabited_Planet_Survive%21_poster.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLr5FxyMwHDVz5aZk513eb6QfFTReTVmBX','url_img':'https://i.ytimg.com/vi/zVByu3r-GjM/hqdefault.jpg','part':'الاول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الممالك الثلاث','url_image':'https://image.tmdb.org/t/p/w300_and_h450_bestv2/677rumxZTFjxmkr1BZE2P3aHNer.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdOdp5FFZhsG0EQAug76hHg','url_img':'https://i.ytimg.com/vi/PxhGW0Lxhgg/hqdefault.jpg','part':'الاول','numbers':55,'fk_parts_series':0}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'رئيس مجلس الطلبه- نادله','url_image':'https://cdn.myanimelist.net/images/anime/6/25254l.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLZB5-HkQsg_ospRfFwZpupBtJfnpAYMsl','url_img':'https://i.ytimg.com/vi/OYMMDCp-hKo/maxresdefault.jpg','part':'الاول','numbers':28,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'فرسان النينجا','url_image':'https://c-fa.cdn.smule.com/rs-s-sf-4/arr/5c/c9/adf4483d-8a8c-40ab-bb93-0512eaa43552.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7qW6AlU7Fu4pNeGr5gIXUL5C7mifX0rL','url_img':'https://www.arteenz.com/files/image/hqdefault_919.jpg','part':'الاول','numbers':24,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ساكورا','url_image':'https://i.pinimg.com/736x/12/38/40/1238400c3467081b76bb297b57edb472.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLg18i8BkU_hPf__clNz1QRZLDtRTYSKgB','url_img':'https://3.bp.blogspot.com/-hOQb06TeBT4/T5-dsBD7u-I/AAAAAAAAJBI/mCjSKLJpImU/s1600/Haruno_Sakura___vector_by_CrazyAngel88.jpg','part':'الاول','numbers':10,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'جونكر غزاة من الفضاء','url_image':'https://upload.wikimedia.org/wikipedia/ar/0/01/%D8%BA%D8%B2%D8%A7%D8%A9_%D9%85%D9%86_%D8%A7%D9%84%D9%81%D8%B6%D8%A7%D8%A1.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAeD39XU1L905Lb1nRrCQD0N','url_img':'https://i.ytimg.com/vi/vAZ2Q-lUGKE/hqdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'زورو جيل جديد','url_image':'https://m.media-amazon.com/images/M/MV5BOThmODQ1NTYtYzIwYS00Y2M3LTljZTItNzc1ZTM4MzE3N2JlXkEyXkFqcGdeQXVyMjM5NDQzNTk@._V1_.jpg','fk_series_category':10}),
          [
            PartsModel.fromMap({'url':'PLIpQ3SVqsUF4FxsjFZnPAjbZkbJDs2x9w','url_img':'https://i.ytimg.com/vi/OBor7_2HfMg/mqdefault.jpg','part':'الاول','numbers':28,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الاميرة ياقوت','url_image':'https://dvdyati.net//media/amira%20yakoot.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAcF7te97AxKepmkf_rS9PHD','url_img':'https://upload.wikimedia.org/wikipedia/ar/d/d7/Yakoot.jpg','part':'الاول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'صديقي المحبب','url_image':'https://3.bp.blogspot.com/-gQuFhZCVaMs/UdjC8XlZBTI/AAAAAAAAQf8/E6eAUEaRqYs/s1600/Meu+Amigaozao.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLLNccfV_UuqqzTyWe_GdKfGfFlIRlbIH5','url_img':'https://i.ytimg.com/vi/PW5WL-osnVw/maxresdefault.jpg','part':'الاول','numbers':28,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'حديقة المرح','url_image':'https://d2s63a22uzwg40.cloudfront.net/PE/2010/03/19/08/supermamy026975eea7-1.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL5Xo_cpYsx5s0LX16uVcBu3CcjPQYK5Qn','url_img':'https://i.ytimg.com/vi/cAxWzwglB7E/maxresdefault.jpg','part':'الاول','numbers':100,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'زيد والعلوم','url_image':'https://dvdyati.net//media/prod_20131118042829.jpeg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLMaMIdFH9QPVqWigvkUHv4OA2eUE59g5Z','url_img':'https://i.ytimg.com/vi/bRF52Vgd5kM/maxresdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الدنيا روزي','url_image':'https://upload.wikimedia.org/wikipedia/ar/a/a5/%D8%A7%D9%84%D8%AF%D9%86%D9%8A%D8%A7_%D8%B1%D9%88%D8%B2%D9%8A.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLw_nS0jRO9hOYpeC1Iq8IbenE34OPwdU1','url_img':'https://i.ytimg.com/vi/H-N_cz6S0oY/maxresdefault.jpg','part':'الاول','numbers':214,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'براعم هيأ نرسم','url_image':'https://s1.dmcdn.net/v/JUsva1VhLzSEbDNvk/x1080','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAc58Ou5UMTLHqn1c4ujPA6b','url_img':'https://i.ytimg.com/vi/fk7j_2nr6_A/maxresdefault.jpg','part':'الاول','numbers':18,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'القط الفصيح','url_image':'https://stardima.vip/watch/wp-content/uploads/2021/12/3b9b08515-1-185x252.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLbwoEuzvC1jkQcIPE7t6784FJuLCKPZgB','url_img':'https://stardima.vip/watch/wp-content/uploads/2021/12/92ed2bccb-1-300x170.jpg','part':'الاول','numbers':37,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'براعم - حبوب','url_image':'https://2img.net/h/www.supermamy.net/up//uploads/images/supermamy-c8214a730a.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAcMzM5hjulN_AeSqigYIlRl','url_img':'https://i.ytimg.com/vi/LrDOpkO0enU/hqdefault.jpg','part':'الاول','numbers':16,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'عصابة الدالتون','url_image':'https://i1.sndcdn.com/artworks-000409820115-8hqajh-t1080x1080.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAcrnuU-7BwlSMZ2wQt_LAQx','url_img':'https://i.ytimg.com/vi/GwedD2IJEQg/maxresdefault.jpg','part':'الاول','numbers':278,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون المومياء','url_image':'https://upload.wikimedia.org/wikipedia/ar/c/c1/%D8%A7%D9%84%D9%85%D9%88%D9%85%D9%8A%D8%A7%D8%A1_%28%D8%B1%D8%B3%D9%88%D9%85_%D9%85%D8%AA%D8%AD%D8%B1%D9%83%D8%A9%29.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL0FZOH_h6Jnmx5R1J3suutzv_Z62LyhGH','url_img':'https://i.ytimg.com/vi/XIsbQm-EJB4/hqdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كوكب كراكيب','url_image':'https://upload.wikimedia.org/wikipedia/ar/b/bd/Karakep.jpg','fk_series_category':10}),
          [
            PartsModel.fromMap({'url':'PLQhKUCb7oIvrTzQs9yCwBnLv0A5HVYJjE','url_img':'https://upload.wikimedia.org/wikipedia/ar/b/bd/Karakep.jpg','part':'الاول','numbers':16,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سوبر هنيدي','url_image':'https://media0043.elcinema.com/uploads/_315x420_219a91a4cc7b53bf6ebc7ca2d28551429fa99ff60a8ce52805c54bb518ae5b11.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLeE5Uj8GCz0Vke6XlTF02y07CXUFhLgDQ','url_img':'https://upload.wikimedia.org/wikipedia/arz/d/d1/Super_henedy.jpg','part':'الاول','numbers':31,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'خربشات','url_image':'https://pm1.aminoapps.com/6425/c5de051cc68dda21e1025d0fe74123505de36297_hq.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':' PL7SSu93IxkAf703qyf4uw7YUrzwBSj_D1','url_img':'https://pm1.aminoapps.com/6425/c5de051cc68dda21e1025d0fe74123505de36297_hq.jpg','part':'الاول','numbers':20,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كونغ فو شاولين','url_image':'https://i.ytimg.com/vi/mqbIMwC1lu4/maxresdefault.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAf703qyf4uw7YUrzwBSj_D1','url_img':'https://i.ytimg.com/vi/mqbIMwC1lu4/maxresdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كوردج الكلب الجبان','url_image':'https://pm1.aminoapps.com/6913/6cd164d788c4ad93411b31f5a2ef440afd2e12ecr1-680-1000v2_uhq.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PLwVqjTNjRRS3RarYTrHKY5rBL0wxPN_0J','url_img':'https://i.ytimg.com/vi/SRDm1AmoJl4/maxresdefault.jpg','part':'الاول','numbers':10,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'خلف حائط الحديقه','url_image':'https://upload.wikimedia.org/wikipedia/ar/thumb/7/73/Over_the_Garden_Wall_poster.jpg/230px-Over_the_Garden_Wall_poster.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLyHCiVmQd0qarZm1D2WYkDcak6bXxgqSn','url_img':'https://i.ytimg.com/vi/uEARS5g1C4w/maxresdefault.jpg','part':'الاول','numbers':10,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'يحيا انجلو','url_image':'https://aliennetworktveg.weebly.com/uploads/2/5/4/5/25455938/4071117.png','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL8ntBpebBrY-mHC0VfOcFREYYCu9m3_8b','url_img':'https://i.ytimg.com/vi/LYd8s9SQFEo/hqdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL8ntBpebBrY9qQbB1tMKaBeTXfZnxEcZY','url_img':'https://i.ytimg.com/vi/wfpZF7QZy70/hqdefault.jpg','part':'الثاني','numbers':11,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL1gbxNozHe8rc27fG_5IDmQo-5dtzMKDn','url_img':'https://i.ytimg.com/vi/_lDBLuIr220/sddefault.jpg','part':'الثالث','numbers':25,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL7SSu93IxkAdBOjDNTnEquoJD8spgG_99','url_img':'https://i.ytimg.com/vi/2R2wPJpZ4uI/hqdefault.jpg','part':'الرابع','numbers':67,'fk_parts_series':0}),
          ]
      ),


      await createSeries(
          db,
          SeriesModel.fromMap({'name':'النسر الذهبي بيبيرو','url_image':'https://upload.wikimedia.org/wikipedia/ar/2/2f/%D8%A7%D9%84%D9%86%D8%B3%D8%B1_%D8%A7%D9%84%D8%B0%D9%87%D8%A8%D9%8A.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLQ2wejqLZ8VFfxwbmyc5o70ZuMEj3w3z9','url_img':'https://i.ytimg.com/vi/lVlHj13zJGk/hqdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أنا وأختي','url_image':'https://pm1.aminoapps.com/6727/b0b8d086ca17ad3a15c00f5d443757a636939b27v2_00.jpg','fk_series_category':8}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAeslN_Bg0UGT4gicitUsQGy','url_img':'https://i.ytimg.com/vi/hF5yHBQwSB4/hqdefault.jpg','part':'الاول','numbers':51,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل دانيه','url_image':'https://media0043.elcinema.com/uploads/_320x_61b38321de3c1a51526bcbbfa8df450577266c2cdbf2581c39d03ff18768884c.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL-8PucZNQeq4awiXZtLuQZPigAVpycG2q','url_img':'https://i.ytimg.com/vi/K0RGVJLY7cE/hqdefault.jpg','part':'الاول','numbers':15,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL-8PucZNQeq4AphNSz4L9Mug6CUoE94xC','url_img':'https://i.ytimg.com/vi/iC9-uweBze4/maxresdefault.jpg','part':'الثاني','numbers':15,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL-8PucZNQeq6Iq9569HL9hkzo5DCrF_Ti','url_img':'https://i.ytimg.com/vi/ShxYbygfmLk/mqdefault.jpg','part':'الثالث','numbers':15,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL-8PucZNQeq47XyNudmur3dxWkqxId8yk','url_img':'https://i.ytimg.com/vi/Ad_Lbgk-pos/maxresdefault.jpg','part':'الرابع','numbers':15,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL-8PucZNQeq4Wg1klXkQeB5ts2ZLtWJOD','url_img':'https://i.ytimg.com/vi/Ku6TyYckBuk/maxresdefault.jpg','part':'الخامس','numbers':16,'fk_parts_series':0}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ماسه','url_image':'https://i.ytimg.com/vi/RtoF6zIsS1g/hqdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL921qE6zItpwfcS3mzXBFEjH5DkesTtEn','url_img':'https://i.ytimg.com/vi/RtoF6zIsS1g/hqdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ماركو الصغيرة','url_image':'https://vidline.net/cartoon/wp-content/uploads/2023/04/mrk.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL43IbstUgzf26_APoOxIeIyJuT7DclqGJ','url_img':'https://i.ytimg.com/vi/TMUz2zQtZcU/maxresdefault.jpg','part':'الاول','numbers':15,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون النساء الصغيرات','url_image':'https://admango.cdn.mangomolo.com/analytics/uploads/71/61f11945a3.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLv6dUcpNdvpng7uDi8tLI6s41GqaqAal8','url_img':'https://vgg.fosta-tv.com/uploads/thumbs/95979238b-1.jpg','part':'الاول','numbers':50,'fk_parts_series':0}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'فتيات وامنيات','url_image':'https://media0043.elcinema.com/uploads/_315x420_d37c3c9580c3a93e9f79ee63bf94de38eaf1ab866586eeaca8bfb0819268646b.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLBi9RC4H0BwgKgTxt_bKd10XuL9nRxECG','url_img':'https://i.ytimg.com/vi/HpXoGgp-buw/hq720.jpg','part':'الاول','numbers':24,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ميراكولوس','url_image':'https://pm1.aminoapps.com/6543/adec1c8167f5eaea2e5c0cc7b8516887055995b0_00.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLeFFnqFa9AVQglehcZeeozppNcYmeSCLy','url_img':'https://i.ytimg.com/vi/Jpw3vU7mads/maxresdefault.jpg','part':'الاول','numbers':25,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PLKleAUdJdQnYoES7H_XWEJK3GezI7ZE7T','url_img':'https://i.ytimg.com/vi/NqW4hwGHIjc/maxresdefault.jpg','part':'الثاني','numbers':26,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PLeFFnqFa9AVRgSI4vUrdBOwF2crQZ690a','url_img':'https://i.ytimg.com/vi/CdvFVgcnSG0/hqdefault.jpg','part':'الثالث','numbers':66,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PLeFFnqFa9AVQzOgH3RyCWvOwf-At3qt7I','url_img':'https://i.ytimg.com/vi/njBqEBYcDBw/sddefault.jpg','part':'الرابع','numbers':26,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PLeFFnqFa9AVTIb9zuaABDzNu0VNds7wRn','url_img':'https://i.ytimg.com/vi/NvubSIp1hDc/sddefault.jpg','part':'الخامس','numbers':57,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'لولي روك','url_image':'https://m.media-amazon.com/images/M/MV5BODJlMDAwMTgtMWQwOC00ZDIyLWEwMjEtN2I1MTIwMTZjNTNjXkEyXkFqcGdeQXVyMTU1MTc2MzU0._V1_.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLS6ewM-b8-NGSGuvl39OWTX027__qpuzr','url_img':'https://i.ytimg.com/vi/mbp77AasRs0/maxresdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PLH7sDFPfb606vSUVXTKXnoYZ2f8q1exSc','url_img':'https://i.ytimg.com/vi/5zrG1ZI93Sk/maxresdefault.jpg','part':'الثاني','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'التوأم المختلف','url_image':'https://i.ytimg.com/vi/8NgKAJ29_8g/hqdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLFsOCpW1G3m_6U9V_mddgB0ODqWtgDOX2','url_img':'https://i.ytimg.com/vi/8NgKAJ29_8g/hqdefault.jpg','part':'الاول','numbers':12,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':' فريق القوه','url_image':'https://upload.wikimedia.org/wikipedia/ar/thumb/e/e5/%D9%82%D9%88%D8%A9_%D8%A7%D9%84%D9%81%D8%B1%D9%8A%D9%82.jpg/280px-%D9%82%D9%88%D8%A9_%D8%A7%D9%84%D9%81%D8%B1%D9%8A%D9%82.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLcZ321VAN59xgW-H_kVGhLXAmIruOvCuP','url_img':'https://i.ytimg.com/vi/fKXa_fY5U0k/maxresdefault.jpg','part':'الاول','numbers':12,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرة قدم المجرات','url_image':'https://cartoons4u.net/wp-content/uploads/2020/12/01cdfefbee8feae2f5a00f444437160f-1173-poster.jpg','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PLjrpb6f1T6CISETIOWoVyow9_o50cOP5J','url_img':'https://scorpion1333.wordpress.com/wp-content/uploads/2009/06/galactik-football1.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL7SSu93IxkAekfylh0-Tbs9oQ5bVPyl5R','url_img':'https://scorpion1333.wordpress.com/wp-content/uploads/2009/06/galactik-football1.jpg','part':'الثاني','numbers':24,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PLzSuyhXjReD0CK_QpysRsoZkLfsW7toSr','url_img':'https://scorpion1333.wordpress.com/wp-content/uploads/2009/06/galactik-football1.jpg','part':'الثالث','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'فرسان المدرعات','url_image':'https://www.ooanime.com/files/a3dc7ab54b59274aafb52ef298b5d18d.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7mw5OpVcxHwqChsF5HPTd8fNXvqg8iXT','url_img':'https://s2.dmcdn.net/v/RRaPP1YyvWzfkTU22/x1080','part':'الاول','numbers':31,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'حكايات من الشرق','url_image':'https://i.ytimg.com/vi/jLbBKOcPxEQ/hqdefault.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PL2kUPEkz2ILT7eLFIz76yWftNhy8dUaWh','url_img':'https://i.ytimg.com/vi/enUVah7QsXY/hqdefault.jpg','part':'الاول','numbers':11,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'حكايات القط','url_image':'https://www.arabic-toons.com/images/anime/cat_1420279419.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PLjecVLoGBcuBthHvKkesuyg-Vph7PvumU','url_img':'https://d35k3t8lxmml3g.cloudfront.net/905/78160835_481685835799998_2140980672376864768_n.jpg','part':'الاول','numbers':14,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'السباق الكبير','url_image':'https://www.kids.almo7eb.com/thumbs/2021/08/219794156_Dash!_Yonkuro.jpeg','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PLKbQBmCt2Z8QzoMiO7DYE1cW93cdvn_Ep','url_img':'https://i.ytimg.com/vi/_QZo40OMEGA/maxresdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'قصص اوم نوم','url_image':'https://i.ytimg.com/vi/s9ciZLJh2BI/oar2.jpg','fk_series_category':7}),
          [
            PartsModel.fromMap({'url':'PL8vI8lapRm8QXSAED0ZKKNN3KjiIN3b9F','url_img':'https://i.ytimg.com/vi/yYP-ZWYUGJk/maxresdefault.jpg','part':'الاول','numbers':64,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'السائق','url_image':'https://upload.wikimedia.org/wikipedia/ar/8/8a/%D8%A3%D9%86%D9%85%D9%8A_%D8%A7%D9%84%D8%B3%D8%A7%D8%A6%D9%82.jpg','fk_series_category':2}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAd3xJuDrkun2jiTs39OWL5j','url_img':'https://i.ytimg.com/vi/N2Q4CvBOpdA/hqdefault.jpg','part':'الاول','numbers':31,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'النمر الوردي','url_image':'https://i1.sndcdn.com/artworks-000044239538-63aip2-t500x500.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLn1b_GsJgM8paX1Ec8uNTOlBrkYzQvIiI','url_img':'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEh2s6UMubF0WCMkGqZ5UqqXNzdrW22yLRUxuRt8EjXhh7M6oLbDNL416961V9yKMRLi1QHT7P_eH2xtCzLmYNaWkhnwWwKhAjzO_8JtyTlOXbSSvGzGZ0PrM03yiTtt1qRPNcaUkZ_oEA/w1600/the-pink-panther.jpg','part':'الاول','numbers':22,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أليس في بلاد العجائب','url_image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRD13ZLQv5X8x9Vb99wrWtYJCd7Eui5_4bDew0-KVQVEw&s','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLyqm9JxlG4o1wwKyiaxTRiQpfVgpOrkJz','url_img':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRD13ZLQv5X8x9Vb99wrWtYJCd7Eui5_4bDew0-KVQVEw&s','part':'الاول','numbers':26,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PLyqm9JxlG4o0rYQtNGtguKstjIQfilME-','url_img':'https://i.pinimg.com/originals/22/af/ca/22afca07a8c0ca0bbf799b4ad8ebe2a5.jpg','part':'الثاني','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'المتسابق فيروكي','url_image':'https://cloudfront.ninanovelas.com/kiwi/assets/img/program/furiki-wheels-500x500-624b12d87893b.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLBrnIvzqBnbYH0ZiKA9t4hXdxliU9i5pC','url_img':'https://cloudfront.ninanovelas.com/media_13620210607122139312/pictures/img009.jpg','part':'الاول','numbers':19,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'القوة الرباعية','url_image':'https://www.arabic-toons.com/images/anime/cat_1462605324.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdT6fiF7AQ_2lZuaw0Ere6b','url_img':'https://i.ytimg.com/vi/7SfcHlCXXq0/hq720.jpg','part':'الاول','numbers':66,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كرتون ياكاري','url_image':'https://media0043.elcinema.com/uploads/_320x_df1c350cdc9b30344923dc8229eb662a08b3b021a9cfca5eb570d3ff9172b4d9.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLofbysmFYfHp0TzxMs7LwlzFQWOOYMXtT','url_img':'https://i.ytimg.com/vi/QyqnutHyVRY/hqdefault.jpg','part':'الاول','numbers':57,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'السبع المدهش','url_image':'https://i.ytimg.com/vi/Zxr01GEwfE0/hqdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdxCDxI5Tj_Dk6qpERUrEEL','url_img':'https://arabiccartoon.org/wp-content/uploads/2021/10/04-e1634782935463.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'رانزي المدهشه','url_image':'https://www.kids.almo7eb.com/thumbs/2020/11/518564336_Ranze_AlMudhisha.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLJpXRPW9OYtFGUEMDoCSyGM6lSG3LJlk2','url_img':'https://s2.dmcdn.net/v/IRM9V1VYVtr95rbUj/x1080','part':'الاول','numbers':34,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'نمور الأبيض','url_image':'https://i.ytimg.com/vi/c6RjbDTykGc/maxresdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL_F1d6uyBKtpNJkDb9RW2UO3pI4hXpfs0','url_img':'https://i.ytimg.com/vi/KPslcImcPSU/maxresdefault.jpg','part':'الاول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'متجر السيدة ورده جوريه','url_image':'https://watanflix.com/images/series/1470825803.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLjkhCnSD0bjdb4j8qHujXtFiAMBpXW1JA','url_img':'https://i.ytimg.com/vi/AWrRrnsUEuE/sddefault.jpg','part':'الاول','numbers':50,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أنمي ساموراي 7','url_image':'https://upload.wikimedia.org/wikipedia/en/thumb/e/ea/Samurai7.png/230px-Samurai7.png','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLg18i8BkU_hMTNg4G5ZUZCL5r_wLWPZHm','url_img':'https://i.ytimg.com/vi/t4xo6FVLi8o/maxresdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مسلسل أنمي هاجيكي','url_image':'https://www.arabic-toons.com/images/anime/cat_1432587093.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7tObbKrK4IoFa-cfq-JDapgAAiE7BtBw','url_img':'https://i.ytimg.com/vi/YxLx55nPMiM/maxresdefault.jpg','part':'الاول','numbers':25,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أنمي رماد الحرب','url_image':'https://pm1.aminoapps.com/8315/50df0629be228d47883c9e502727f9f78ff907c4r1-300-400v2_00.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7tObbKrK4IqyhfjikfksF51wVhzgZx0W','url_img':'https://i.ytimg.com/vi/0YwpdkZhVmg/hq720.jpg','part':'الاول','numbers':4,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أنمي ليريا','url_image':'https://pm1.aminoapps.com/6975/434202dc14503b3b0a7ed891fb96e42e09fbd22br1-512-484v2_hq.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7tObbKrK4IrYZ42Fkhvy6B-k8FkSi-T6','url_img':'https://i.ytimg.com/vi/emE0ak0Ezog/hqdefault.jpg','part':'الاول','numbers':6,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الصياد','url_image':'https://upload.wikimedia.org/wikipedia/ar/6/6e/%D9%85%D9%84%D8%B5%D9%82_%D8%B3%D9%88%D9%84%D8%AA%D9%8A_%D8%B1%D8%A7%D9%8A.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLyMkpEG8suQjF7qBP_897QDwsNclVMvT9','url_img':'https://www.animeprintz.com/image/cache/s/solty-rei-195803-74054-wd-800x500.jpg','part':'الاول','numbers':25,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ويب دايفر','url_image':'https://upload.wikimedia.org/wikipedia/ar/f/f8/Denn%C5%8D_B%C5%8Dkenki_Webdiver_poster.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLyMkpEG8suQjDbuY1f96I8jiYlanQwhPM','url_img':'https://i.ytimg.com/vi/k_ZOTXy3Tuc/maxresdefault.jpg','part':'الاول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'جاد جار','url_image':'https://imgsrv.crunchyroll.com/cdn-cgi/image/format=auto,fit=contain,width=480,height=720,quality=85/catalog/crunchyroll/60f030db7069a545f171f33b19bdd924.jpe','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLyMkpEG8suQhlE-lWi8nJc4Jx1gADE53N','url_img':'https://static.tvtropes.org/pmwiki/pub/images/gad_guard_7025.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سكان تو غو','url_image':'https://i.pinimg.com/474x/4f/6a/7b/4f6a7b64b6f1050d49ed7cbf2608d758.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLyMkpEG8suQjC1ALfxvgIRsRFbFQAaP7G','url_img':'https://pm1.aminoapps.com/7636/61610881d1e21abe3144da062068d24969280331r1-748-421v2_hq.jpg','part':'الاول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'فريق الأنقاذ الالي','url_image':'https://upload.wikimedia.org/wikipedia/ar/5/53/%D9%81%D8%B1%D9%8A%D9%82_%D8%A7%D9%84%D8%A5%D9%86%D9%82%D8%A7%D8%B0_%D8%A7%D9%84%D8%A2%D9%84%D9%8A.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLyMkpEG8suQigoqyHtlwECvXJoT-WC-1e','url_img':'https://pm1.aminoapps.com/8137/4dd83b7c310647238c6513b5a9e9050325c811a8r1-1437-607v2_hq.jpg','part':'الاول','numbers':53,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كوكب الباندا','url_image':'https://upload.wikimedia.org/wikipedia/ar/f/ff/%D9%83%D9%88%D9%83%D8%A8_%D8%A7%D9%84%D8%A8%D8%A7%D9%86%D8%AF%D8%A7.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLyMkpEG8suQiQ_JbZwe9iPVz8Xi0RvRi9','url_img':'https://pm1.aminoapps.com/7035/1e6066bcadd1b7f3ac2ba87a13c539034e25cafbr1-512-287v2_00.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'باور باتل واتش كار','url_image':'https://i.pinimg.com/236x/b7/19/ac/b719aceb9f9b5fe415e2286ec4981fa4.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLyMkpEG8suQhI3ntVCMWxRO8-Lw8R30-c','url_img':'https://www.animationmagazine.net/wordpress/wp-content/uploads/power-battle-watch-car-post.jpg','part':'الاول','numbers':52,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'أسطورة النسر','url_image':'https://upload.wikimedia.org/wikipedia/ar/archive/b/b5/20231126091424%21%D8%A3%D8%B3%D8%B7%D9%88%D8%B1%D8%A9_%D8%A7%D9%84%D9%86%D8%B3%D8%B1.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PL7tObbKrK4Ipxd1kqwX8F5Qry6jHaF2BR','url_img':'https://i.ytimg.com/vi/IOdMoH2FwK0/maxresdefault.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الاشاوش','url_image':'https://pm1.aminoapps.com/7609/68882f4cdc754b22cece6945c2081b169cfc5df8r1-621-493v2_uhq.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLn1Nhda1a8eBOAKsIEgdX8V2H0P1wwKo8','url_img':'https://pm1.aminoapps.com/7609/68882f4cdc754b22cece6945c2081b169cfc5df8r1-621-493v2_uhq.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':' باور توب بليت','url_image':'https://i1.sndcdn.com/artworks-000132650616-5xb9ya-t500x500.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PLn1Nhda1a8eAxKwgIMBxg1buygHmFsvvX','url_img':'https://i.ytimg.com/vi/74wP5B2V24A/maxresdefault.jpg','part':'الاول','numbers':39,'fk_parts_series':0}),
          ]
      ),

      await createSeries(
          db,
          SeriesModel.fromMap({'name':'عالم سمسم','url_image':'https://media0043.elcinema.com/uploads/_320x_6800cac64c0877d99459e3f57e09f62c3bc2ca1ba5d0306eaf49299eae75344b.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLh4Dz0rlmyn4fRgQ-eY0uUW0Yxdr1UD1V','url_img':'https://www.swalif.net/swalifsite/wp-content/uploads/%D9%85%D8%AC%D9%85%D9%88%D8%B9%D8%A9-%D9%83%D8%AA%D8%A8-%D8%B9%D8%A7%D9%84%D9%85-%D8%B3%D9%85%D8%B3%D9%85-%D9%85%D8%AA%D8%A7%D8%AD%D9%87-%D9%85%D8%AC%D8%A7%D9%86%D8%A7-%D8%B9%D9%84%D9%89-%D8%A7%D8%BA%D9%84%D8%A8-%D8%A7%D9%84%D9%85%D8%AA%D8%A7%D8%AC%D8%B1-%D8%A7%D9%84%D8%A7%D9%84%D9%83%D8%AA%D8%B1%D9%88%D9%86%D9%8A%D8%A9.jpg','part':'الاول','numbers':105,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الوالدان السحريان','url_image':'https://media0043.elcinema.com/uploads/_315x420_30fcfbf20fbed1301e0d64e5e71a96144b3d88a38152b9c704d6ba7d81a33332.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAdeiUYhn184T-Ai_XhOsDlY','url_img':'https://i.ytimg.com/vi/EA5CTfxUJqQ/maxresdefault.jpg','part':'الاول','numbers':99,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'كسلان - قناة ماجد','url_image':'https://upload.wikimedia.org/wikipedia/ar/archive/8/87/20231126111815%21%D9%83%D8%B3%D9%84%D8%A7%D9%86.png','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAegKBQvN5zpSpMHgJPapT-t','url_img':'https://i.ytimg.com/vi/eCpc9fsblAw/maxresdefault.jpg','part':'الاول','numbers':44,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'سلغيترا','url_image':'https://media0043.elcinema.com/uploads/_315x420_d665cc9eff24c011d7f5152e1f714540777e012e471715eed681b895a8c7bcb3.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLr1-u2E9gH9PKuu1FGe_lRnAJQQAEgYc8','url_img':'https://i.ytimg.com/vi/HSGgRoC0I6k/maxresdefault.jpg','part':'الاول','numbers':37,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL7SSu93IxkAfVZi5ozDG_O-7kbFfH5QQ9','url_img':'https://i.ytimg.com/vi/Aj220RXDaJs/hq720.jpg','part':'الثاني','numbers':25,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL_R94X3ugmojJGp4E85fvBJR1XXGNkQuL','url_img':'https://www.kids.almo7eb.com/upload/2016/03/Slugterra1.jpg','part':'الثالث','numbers':13,'fk_parts_series':0}),
            PartsModel.fromMap({'url':'PL7SSu93IxkAePO5joKnJNCtpzK0Th0G0N','url_img':'https://i.ytimg.com/vi/wlL2OovdIsE/hq720.jpg','part':'الرابع','numbers':4,'fk_parts_series':0}),
          ]
      ),
      // await createSeries(
      //     db,
      //     SeriesModel.fromMap({'name':'رنين الجواهر','url_image':'https://pm1.aminoapps.com/6600/fd08b1879649ad6351261d01ac0af891b3e3b537_00.jpg','fk_series_category':4}),
      //     [
      //       PartsModel.fromMap({'url':'PLhr_FfCLBxoqhl0kMKeOdTdjtN2rEN-gg','url_img':'https://i.pinimg.com/550x/33/56/c7/3356c7a6460369f99660acb4b14d7ddb.jpg','part':'الاول','numbers':48,'fk_parts_series':0}),
      //     ]
      // ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات منصور كامل','url_image':'https://media0043.elcinema.com/uploads/_320x_4e94658c08059d577c48e976f6fd7d8c9d452da1dd76047053de057d2bc5ce07.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PLrEO7bVLqAMuScO-sYqj_E-wgx5i2jdQi','url_img':'https://cdn.al-ain.com/images/2022/11/16/173-212558-emirati-cartoon-series-mansour_700x400.jpg','part':'الاول','numbers':17,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'احلام جونغ غوم','url_image':'https://i.ytimg.com/vi/5d8_NOYDXyM/maxresdefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL_F1d6uyBKtrTHh41L2fmDqvExeR52TXq','url_img':'https://i.ytimg.com/vi/5d8_NOYDXyM/maxresdefault.jpg','part':'الاول','numbers':24,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'العملاق','url_image':'https://upload.wikimedia.org/wikipedia/ar/3/37/%D8%A7%D9%84%D8%B9%D9%85%D9%84%D8%A7%D9%82_%28%D8%A3%D9%86%D9%85%D9%8A%29.jpg','fk_series_category':1}),
          [
            PartsModel.fromMap({'url':'PLf1wNJgkbuR6lLraz4cCHKfETu8hxlnOD','url_img':'https://s2.dmcdn.net/v/23Svj1VYIZC0APr33/x1080','part':'الاول','numbers':10,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ميمونه ومسعود','url_image':'https://pm1.aminoapps.com/8126/372205df0cb8ecd7c62db59cd07dbbbf603ea1bdr1-760-760v2_hq.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLt_luoZum2FFWUeP4oleICWF4uj3WsuWt','url_img':'https://i.ytimg.com/vi/-_TO7i0CP9c/hq720.jpg','part':'الاول','numbers':26,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'ودعا ماركو','url_image':'https://i.pinimg.com/474x/10/ca/3a/10ca3a07c5e81106788635da27f1cc6f.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PL8ZmCTz3s11OjxGVDWN2P8i5i5hRppslj','url_img':'https://i.ytimg.com/vi/JyjkeJcRr0w/maxresdefault.jpg','part':'الاول','numbers':51,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'مغامرات نيلز','url_image':'https://upload.wikimedia.org/wikipedia/ar/9/9e/C_Nils.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLhT1vEHXXEgM89gW84JGVCIBrZRnf0a5A','url_img':'https://i.ytimg.com/vi/W1QRLDajNDY/sddefault.jpg','part':'الاول','numbers':51,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'حياة البراري','url_image':'https://i.ytimg.com/vi/0RF2qWAVEmQ/sddefault.jpg','fk_series_category':4}),
          [
            PartsModel.fromMap({'url':'PLWDqcpExt6qpzUrfkmBBLkGdajQ_4CBGl','url_img':'https://i.ytimg.com/vi/0RF2qWAVEmQ/sddefault.jpg','part':'الاول','numbers':24,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'الأبطال المبتدئون','url_image':'https://i.ytimg.com/vi/yV0YVthL1SE/maxresdefault.jpg','fk_series_category':5}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAciXLg_u3PWSY-a2ACoFp7o','url_img':'https://i.ytimg.com/vi/yV0YVthL1SE/maxresdefault.jpg','part':'الاول','numbers':24,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'التوام لويز لوت','url_image':'https://i.ytimg.com/vi/6ETl1r-cNoU/hqdefault.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL-dRqX4mNMsB9DI8dK8TlhTny8aWdq0K8','url_img':'https://i.ytimg.com/vi/6ETl1r-cNoU/hqdefault.jpg','part':'الاول','numbers':24,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'عالم مشمش','url_image':'https://i.ytimg.com/vi/B3DkIpZJV0Y/hq720.jpg','fk_series_category':3}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAeyn7S8dKFbOFmM1sGNiHGF','url_img':'https://i.ytimg.com/vi/B3DkIpZJV0Y/hq720.jpg','part':'الاول','numbers':24,'fk_parts_series':0}),
          ]
      ),
      await createSeries(
          db,
          SeriesModel.fromMap({'name':'بي باتل بيرست سيرج','url_image':'https://i.ytimg.com/vi/_EHJijq7BIk/hq720.jpg','fk_series_category':9}),
          [
            PartsModel.fromMap({'url':'PL7SSu93IxkAcmEf-EzJlPCPBIdWYpcMki','url_img':'https://i.ytimg.com/vi/_EHJijq7BIk/hq720.jpg','part':'الاول','numbers':24,'fk_parts_series':0}),
          ]
      ),
    ];


 }

  Future<List<int>> createCategory(Database db)async{

  return [
   await db.insert('CATEGORY',{'name':'أكشن',} ),//1
   await db.insert('CATEGORY',{'name':'رياضة',} ),//2
   await db.insert('CATEGORY',{'name':'كوميدي',} ),//3
   await db.insert('CATEGORY',{'name':'منوع',} ),//4
   await db.insert('CATEGORY',{'name':'مغامرات',} ),//5
   await db.insert('CATEGORY',{'name':'جديد',} ),//6
   await db.insert('CATEGORY',{'name':'قصص و حكايات',} ),//7
   await db.insert('CATEGORY',{'name':'حزينه و مؤاثره',} ),//8
   await db.insert('CATEGORY',{'name':'تحديات ومواجهات',} ),//9
   await db.insert('CATEGORY',{'name':'خيال',} ),//10
  ];
  }

  Future<List<int>> createSeries(Database db,SeriesModel series,List<PartsModel> parts )async{
    List<int> data =[ await db.insert('SERIES' ,series.toMap())];
    parts.forEach((part)async {
      part.fk_parts_series=data[0];
      data.add((await db.insert('PARTS', part.toMap() )));
    });
    return data;

  }
}
