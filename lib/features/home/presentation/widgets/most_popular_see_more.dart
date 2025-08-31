
import 'package:flutter/material.dart';
import 'package:restro_app/core/helper/extentions.dart';
import 'package:restro_app/core/routing/routes.dart';
import 'package:restro_app/core/theming/styles.dart';

class MostPopularSeeMore extends StatelessWidget {
  const MostPopularSeeMore({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Most popular', style: TextStyles.rubik16W400Regular),
        Row(
          children: [
            GestureDetector(
               onTap: () => context.PushNamed(Routes.allRestaurants),
              child: Text('See more', style: TextStyles.Lato12W400RegularGrey)),
            SizedBox(width: 5),
            const Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey),
          ],
        ),
      ],
    );
  }
}
