// ignore_for_file: avoid_print

import 'package:dio/dio.dart';
import 'package:rick_and_morty_app/data/web_services/dio_helper.dart';

class CharactersWebServices {
  final Dio dioChar = DioHelper.createDio();

  Future<dynamic> getAllCharacters() async {
    try {
      Response response = await dioChar.get("/character");
      print(response.data.toString());
      return response.data;
    } on DioException catch (e) {
      print('Dio Error Type: ${e.type}');
      print('Dio Error Message: ${e.message}');
      print('Request URL: ${e.requestOptions.uri}');
      print('Response: ${e.response?.data}');
      rethrow;
    }
  }

  Future<dynamic> getCharactersById(List<int> ids) async {
    try {
      final idsString = ids.join(',');
      print(idsString);
      Response response = await dioChar.get("/character/$idsString");
      print(response.data.toString());
      return response.data;
    } on DioException catch (e) {
      print('Dio Error Type: ${e.type}');
      print('Dio Error Message: ${e.message}');
      print('Request URL: ${e.requestOptions.uri}');
      print('Response: ${e.response?.data}');
      rethrow;
    }
  }
}
