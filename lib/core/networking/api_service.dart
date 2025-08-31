import 'package:dio/dio.dart';
import 'package:restro_app/core/networking/api_constants.dart';

class ApiService {
  final Dio dio;
  ApiService(this.dio) {
    dio.options.baseUrl = ApiConstants.baseUrl;
    dio.options.connectTimeout = const Duration(seconds: 30);
    dio.options.receiveTimeout = const Duration(seconds: 30);
  }
  Future<Map<String, dynamic>> loginApiRequest({
    required String userData,
    required String password,
  }) async {
    try {
      final res = await dio.get(
        ApiConstants.loginEndpoint,
        data: {"userData": userData, "password": password},
      );
      print('object: ${res.data}');
      return res.data as Map<String, dynamic>;
    } on DioException catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> signUpRequest({
    required String userName,
    required String email,
    required String password,
    required String cPassword,
    required String address,
    required String phone,
  }) async {
    try {
      final res = await dio.post(
        ApiConstants.signUpEndpoint,
        data: {
          "userName": userName,
          "email": email,
          "password": password,
          "cPassword": cPassword,
          "phone": phone,
          "address": address,
        },
      );
      print('object: ${res.data}');
      return res.data as Map<String, dynamic>;
    } on DioException catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getCategoriesRequest() async {
    try {
      final res = await dio.get(ApiConstants.categoriesEndpoint);
      print('getCategories: ${res.data}');
      return res.data as Map<String, dynamic>;
    } on DioException catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getAllRestaurantsRequest() async {
    try {
      final res = await dio.get(ApiConstants.allRestaurantsEndpoint); // endpoint for all restaurants
      print('getRestaurants: ${res.data}');
      return res.data as Map<String, dynamic>;
    } on DioException catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getRestaurantFoodsRequest(
    String restaurantId,
  ) async {
    try {
      final res = await dio.get("/restaurant/$restaurantId/food");
      print('getRestaurantFoods: ${res.data}');
      return res.data as Map<String, dynamic>;
    } on DioException catch (e) {
      rethrow;
    }
  }
}
