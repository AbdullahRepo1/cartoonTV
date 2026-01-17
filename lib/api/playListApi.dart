
import 'package:http/http.dart';
import 'ytRequest.dart';
import 'package:http/http.dart' as http;
class ApiPlayList{
  static const String _key = "AIzaSyDE1AOVacGtTT3tOAH22wax3hA_uqVZr3Y" ;
  Future<http.Response> getPlayList(String url)async{
    Uri uri = Uri(
      scheme:YtRequest.scheme,
      host: YtRequest.host,
      path: YtRequest.path,
      queryParameters: {
        'part':'snippet',
        'maxResults': '50' ,
        'key':_key,
        'playlistId':url,
      }
        );
    final http.Response response = await  http.get(uri).timeout(const Duration(seconds: 50,),onTimeout: () {
      throw ClientException;
    },);
    return response;
  }

  Future<http.Response> getNextPage({required String pageToken,required String url})async{
    Uri uri = Uri(
        scheme:YtRequest.scheme,
        host: YtRequest.host,
        path: YtRequest.path,
        queryParameters: {
          'part':'snippet',
          'maxResults': '50' ,
          'key':_key,
          'playlistId':url,
          'pageToken':pageToken
        }
    );
  final  http.Response response =await  http.get(uri).timeout(const Duration(seconds: 50,),onTimeout: () {
    throw ClientException;
  },);
    return response;
}
}