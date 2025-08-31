import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:restro_app/core/networking/api_service.dart';
import 'package:restro_app/features/login/data/models/user_login_model.dart';

class LoginRepo {
  final ApiService apiService;

  LoginRepo(this.apiService);
  Future<Either<String, UserLoginResponse>> loginrepo({
    required String userData,
    required String password,
  }) async {
    try {
      final response = await apiService.loginApiRequest(
        userData: userData,
        password: password,
      );
      return Right(UserLoginResponse.fromJson(response ));
    }  on DioException catch (e) {
      String errorMessage = 'Unknown error';

      final data = e.response?.data;

      // Safely check if backend returned JSON with EERMsg
      if (data is Map<String, dynamic> && data.containsKey("EERMsg")) {
        errorMessage = data["EERMsg"]?.toString() ?? 'Unknown error';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('An unexpected error occurred');
    }
  }
  }

