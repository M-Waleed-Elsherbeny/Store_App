import 'package:dio/dio.dart';
import 'package:store_app/core/constants/api_constants.dart';
import 'package:store_app/core/services/dio_service.dart';

class AuthRepo {
  DioService dioService = DioService();

  Future<Response> login(
      {required String username, required String password}) async {
    try {
      final Response response = await dioService.post(
        endpoint: ApiConstants.loginEndpoint,
        data: {"username": username, "password": password},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
