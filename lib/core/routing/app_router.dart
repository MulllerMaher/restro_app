import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/core/di/set_up.dart';
import 'package:restro_app/core/routing/routes.dart';
import 'package:restro_app/features/home/logic/categories_cubit.dart';
import 'package:restro_app/features/home/logic/restaurants_cubit.dart';
import 'package:restro_app/features/home/logic/resturant_food_cubit.dart';
import 'package:restro_app/features/home/presentation/screens/all_resturants_screen.dart';

import 'package:restro_app/features/home/presentation/screens/home_screen.dart';
import 'package:restro_app/features/home/presentation/screens/resturant_food_screen.dart';
import 'package:restro_app/features/login/logic/login_cubit.dart';
import 'package:restro_app/features/login/presentation/screens/login_screen.dart';
import 'package:restro_app/features/on_boarding/presentation/screens/on_boarding_screen.dart';
import 'package:restro_app/features/sign_up/logic/sign_up_cubit.dart';
import 'package:restro_app/features/sign_up/presentation/screens/sign_up_screen.dart';

class AppRouter {
  Route onGenerateRoute(RouteSettings settings){
    switch (settings.name) {
      case Routes.onBoarding:
        return MaterialPageRoute(builder: (_) => OnBoardingScreen());
        case Routes.signUp:
        return MaterialPageRoute(builder: (_) => BlocProvider(
          create: (context) => getIt<SignUpCubit>(),
          child: SignUpScreen()));
      
      case Routes.login:
        return MaterialPageRoute(builder: (_) => BlocProvider(
          create: (context) => getIt<LoginCubit>(),
          child: LoginScreen()));
         case Routes.home:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
  providers: [
    BlocProvider(create: (_) => getIt<CategoriesCubit>()..fetchCategories()),
    BlocProvider(create: (_) => getIt<RestaurantsCubit>()..fetchRestaurants()),
  ],
  child: HomeScreen(),
)
        );
        case Routes.allRestaurants:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<RestaurantsCubit>()..fetchRestaurants(),
            child: AllRestaurantsScreen(),
          ),
        ); 
        case Routes.restaurantFoods:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<RestaurantFoodsCubit>()..fetchRestaurantFoods(
                (settings.arguments as Map<String, dynamic>)['restaurantId']
            ),
            child: RestaurantFoodsScreen(
              restaurantId: (settings.arguments as Map<String, dynamic>)['restaurantId'],
              restaurantName: (settings.arguments as Map<String, dynamic>)['restaurantName'],

            ),
          ),
        ); 
        

      
      
      default:
        return MaterialPageRoute(builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Unknown Route')),
          body: Center(child: Text('No route defined for ${settings.name}')),

        ));
    }
   
  }
}
