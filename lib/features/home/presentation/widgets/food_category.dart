import 'package:flutter/material.dart';
import 'package:restro_app/core/theming/styles.dart';

class FoodCategory extends StatelessWidget {
  final String title;
  final String imageUrl;

  const FoodCategory({
    super.key,
    required this.title,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.network(
          imageUrl,
          height: 63,
          width: 57,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.broken_image, size: 57),
        ),
        Text(title, style: TextStyles.rubik14W400RegularBlack),
      ],
    );
  }
}
