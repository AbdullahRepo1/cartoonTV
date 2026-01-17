class PartsModel{
  int? id;
  String url;
  String url_img;
  String part;
  int numbers;
  int fk_parts_series;

  PartsModel(dynamic data):
      id=data['id'],
      url=data['url'],
      url_img=data['url_img'],
      part=data['part'],
      numbers=data['numbers'],
      fk_parts_series=data['fk_parts_series'];

  PartsModel.fromMap(Map<String,dynamic> data):
        id=data['id'],
        url=data['url'],
        url_img=data['url_img'],
        part=data['part'],
        numbers=data['numbers'],
        fk_parts_series=data['fk_parts_series'];

  Map<String,dynamic> toMap()=>{'url':url,'url_img':url_img,'part':part,'numbers':numbers,'fk_parts_series':fk_parts_series};
}