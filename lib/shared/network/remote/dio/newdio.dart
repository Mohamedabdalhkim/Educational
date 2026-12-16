import 'package:dio/dio.dart';

class newdio {
  static Dio? dio;
  static init(){
    dio=Dio(
      BaseOptions(
        baseUrl: "https://newsapi.org/",
            receiveDataWhenStatusError: true
      )
    );
  }
  static Future<Response> getdata({
    required String url,
    required Map<String,dynamic>quiry
}) async{
   return await dio!.get(url,queryParameters:quiry );
  }
}