import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_colors.dart';
import 'package:my_pos/core/theme/app_dimensions.dart';
import 'package:my_pos/core/theme/app_text_styles.dart';
import 'package:my_pos/models/product.dart';

class TProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const TProductCard({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.all(AppDimensions.cardBorderRadius),
      child: InkWell(
        borderRadius: BorderRadius.all(AppDimensions.cardBorderRadius),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(50)),
                child: const Icon(Icons.restaurant, size: 50, color: AppColors.iconPlaceholder),
              ),
              const SizedBox(height: 10),
              Text(product.name, textAlign: TextAlign.center, style: AppTextStyles.productName),
              const SizedBox(height: 5),
              Text('\$${product.price.toStringAsFixed(2)}', style: AppTextStyles.productPrice),
            ],
          ),
        ),
      ),
    );
  }
}
