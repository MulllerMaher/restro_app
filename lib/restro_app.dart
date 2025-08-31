import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restro_app/core/routing/app_router.dart';
import 'package:restro_app/core/routing/routes.dart';

class RestroApp extends StatelessWidget {
  const RestroApp({super.key, required this.appRouter});
  final AppRouter appRouter;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: false,
      splitScreenMode: true,

      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        theme: ThemeData(scaffoldBackgroundColor: Colors.white),
        onGenerateRoute: appRouter.onGenerateRoute,
        initialRoute: Routes.home,
      ),
    );
  }
}
