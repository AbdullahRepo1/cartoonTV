class PlayListModel {
  String? img_url;
  String video_url;
  String title;

  PlayListModel({required this.img_url,required this.video_url, required this.title});
  PlayListModel.dynamic(dynamic data):
      img_url = data['img_url'],
       video_url=data['video_url'],
        title = data['title'];

PlayListModel.fromJson(Map<String,dynamic> data):
      video_url=data['snippet']['resourceId']['videoId'],
      title = data['snippet']['title']
{
  try{
    img_url =  data['snippet']['thumbnails']['medium']['url'] ;
  }catch(exception){
    img_url =  " ";//https://cdn.icon-icons.com/icons2/2783/PNG/512/photo_error_icon_177258.png
  }
}

}