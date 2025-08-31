import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:restro_app/core/di/set_up.dart';
import 'package:restro_app/core/networking/api_service.dart';
import 'package:restro_app/core/routing/app_router.dart';
import 'package:restro_app/restro_app.dart';

void main() {
  ApiService(Dio()).getCategoriesRequest();
  setup();
  runApp(RestroApp(appRouter: AppRouter()));
}
