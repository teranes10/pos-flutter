import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_dimensions.dart';
import 'package:my_pos/widgets/category_bar/category_card.dart';
import 'package:my_pos/core/theme/app_colors.dart';
import 'package:my_pos/core/theme/app_text_styles.dart';

class TCategoryBar extends StatelessWidget {
  const TCategoryBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppColors.cardBackground, borderRadius: BorderRadius.all(AppDimensions.cardBorderRadius)),
      padding: const EdgeInsets.only(top: 10, left: 15, right: 15, bottom: 7.5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: const TextSpan(
                  text: 'Choose Category ',
                  style: AppTextStyles.categoryTitle,
                  children: [TextSpan(text: '\t42+ Categories', style: AppTextStyles.categorySubtitle)],
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('View All', style: AppTextStyles.categoryViewAll),
              ),
            ],
          ),
          const SizedBox(height: 7.5),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 5,
              children: [
                TCategoryCard(label: 'All Items', icon: Icons.restaurant, onTap: () {}),
                TCategoryCard(label: 'Pizza', icon: Icons.local_pizza, onTap: () {}),
                TCategoryCard(label: 'Burger', icon: Icons.lunch_dining, onTap: () {}),
                TCategoryCard(label: 'Rice', icon: Icons.rice_bowl, onTap: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
