import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import 'package:restro_app/core/networking/api_service.dart';

import 'package:restro_app/features/sign_up/data/models/sign_up_model.dart';

class SignUpRepo {
  final ApiService apiService;

  SignUpRepo(this.apiService);
  Future<Either<String, UserSignUpResponse>> signUpRepo({
    required String userName,
    required String email,
    required String password,
    required String cPassword,
    required String address,
    required String phone,

  }) async {
    try {
      final response = await apiService.signUpRequest(
        userName: userName,
        email: email,
        password: password,
        cPassword: cPassword,
        address: address,
        phone: phone,
      );
      return Right(UserSignUpResponse.fromJson(response ));
    } on DioException catch (e) {
  String errorMessage = 'Unknown erro';

  final data = e.response?.data;

  if (data is Map<String, dynamic>) {
    
   
     if (data.containsKey("validationError") && data["validationError"] is List) {
      final errors = data["validationError"] as List;
      if (errors.isNotEmpty && errors.first is Map && errors.first.containsKey("message")) {
        errorMessage = errors.first["message"].toString();
      }
    }
    // Or fallback to "message" if present
    else if (data.containsKey("message")) {
      errorMessage = data["message"].toString();
    }
  }

  return Left(errorMessage);
}
  }
}
