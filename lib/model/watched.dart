class WatchedModel{
  int? id;
  String name;
  String image_url;
  String video_url;

  WatchedModel({this.id,required this.name,required this.video_url,required this.image_url,});
  WatchedModel.dynamic(dynamic data):
  id=data['id'],
  name=data['name'],
  image_url=data['image_url'],
  video_url=data['video_url'];


  WatchedModel.fromMap(Map<String,dynamic> data):
      id=data["id"],
      name=data["name"],
      image_url=data["image_url"],
      video_url=data["video_url"];

  Map<String,dynamic> toMap()=> {'name':name,'image_url':image_url,'video_url':video_url};
}