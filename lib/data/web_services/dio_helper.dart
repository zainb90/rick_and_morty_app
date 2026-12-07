import 'package:dio/dio.dart';
import 'package:rick_and_morty_app/helper/constants/string.dart';

class DioHelper {
  static Dio createDio() {
    return Dio(
      BaseOptions(
        baseUrl: baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
      ),
    );
  }
}
