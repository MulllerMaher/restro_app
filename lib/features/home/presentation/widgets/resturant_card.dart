import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restro_app/core/theming/styles.dart';
import 'package:restro_app/features/home/data/models/resturant_model.dart';


class ResturantCard extends StatelessWidget {
  final RestaurantModel restaurant;
  const ResturantCard({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160.w,
      height: 193.h,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xffEC5500)),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 100.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Image.network(
              restaurant.imageUrl,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                  child: Text(restaurant.title,
                      style: TextStyles.rubik11W400Regular,
                      overflow: TextOverflow.ellipsis)),
              Row(
                children: [
                  Text(restaurant.rating.toString()),
                  const Icon(Icons.star, size: 16, color: Colors.black),
                ],
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                  restaurant.pickUp || restaurant.delivery
                      ? "Open now"
                      : "Closed",
                  style: const TextStyle(color: Colors.green)),
              Text(restaurant.workingTime),
            ],
          ),
          SizedBox(height: 4.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Delivery time"),
              Text("45 min"), 
            ],
          ),
        ],
      ),
    );
  }
}
