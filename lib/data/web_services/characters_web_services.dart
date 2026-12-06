// ignore_for_file: avoid_print

import 'package:dio/dio.dart';
import 'package:rick_and_morty_app/constants/string.dart';

class CharactersWebServices {
  late Dio dio;
  CharactersWebServices() {
    BaseOptions options = BaseOptions(
      baseUrl: baseUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    );
    dio = Dio(options);
  }

  Future<dynamic> getAllCharacters() async {
    try {
      Response response = await dio.get("/character");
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
