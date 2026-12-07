

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:rick_and_morty_app/data/web_services/dio_helper.dart';

class EpisodesWebSevices {
  final Dio dioEp = DioHelper.createDio();
  final Dio dio = DioHelper.createDio();
  
  Future<dynamic> getAllEpisodes() async {
    try {
      Response response = await dioEp.get("/episode");
      debugPrint(response.data.toString());
      return response.data;
    } on DioException catch (e) {
      debugPrint('Dio Error Type: ${e.type}');
      debugPrint('Dio Error Message: ${e.message}');
      debugPrint('Request URL: ${e.requestOptions.uri}');
      debugPrint('Response: ${e.response?.data}');
      rethrow;
    }
  }

    Future<dynamic> getEpisodesById(List<int>ids) async {

    try {
      final idsString = ids.join(',');
      debugPrint(idsString);
      Response response = await dioEp.get("/episode/$idsString");
      debugPrint(response.data.toString());
      return response.data;
    } on DioException catch (e) {
      debugPrint('Dio Error Type: ${e.type}');
      debugPrint('Dio Error Message: ${e.message}');
      debugPrint('Request URL: ${e.requestOptions.uri}');
      debugPrint('Response: ${e.response?.data}');
      rethrow;
    }
  }

  Future<dynamic> getEpisodeByUrl(String url) async {

    try {
      
      debugPrint(url);
      Response response = await dio.get(url);
      debugPrint(response.data.toString());
      return response.data;
    } on DioException catch (e) {
      debugPrint('Dio Error Type: ${e.type}');
      debugPrint('Dio Error Message: ${e.message}');
      debugPrint('Request URL: ${e.requestOptions.uri}');
      debugPrint('Response: ${e.response?.data}');
      rethrow;
    }
  }
}
