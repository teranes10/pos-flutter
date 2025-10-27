import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_dimensions.dart';
import 'package:my_pos/widgets/common/quantity_button.dart';
import 'package:my_pos/core/theme/app_colors.dart';
import 'package:my_pos/core/theme/app_text_styles.dart';
import 'package:my_pos/models/cart_item.dart';

class TBillItem extends StatelessWidget {
  final CartItem item;
  final VoidCallback onRemove;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const TBillItem({super.key, required this.item, required this.onRemove, required this.onIncrement, required this.onDecrement});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 7.5),
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
          decoration: BoxDecoration(color: AppColors.billItemBackground, borderRadius: BorderRadius.all(AppDimensions.cardBorderRadius)),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(25)),
                child: const Icon(Icons.abc, color: AppColors.iconPlaceholder),
              ),
              const SizedBox(width: 7.5),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.name, style: AppTextStyles.billItemName),
                    Text(item.price.toStringAsFixed(2), style: AppTextStyles.billItemPrice),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: -2.5,
          right: -2.5,
          child: IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: onRemove,
            icon: Icon(Icons.delete_forever_rounded, color: AppColors.error),
            iconSize: 18,
          ),
        ),
        Positioned(
          bottom: 12,
          right: 5,
          child: Container(
            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(25)),
            padding: const EdgeInsets.all(4),
            child: Row(
              children: [
                TQuantityButton(
                  icon: Icons.remove,
                  background: AppColors.billItemBackground,
                  color: AppColors.secondary,
                  onPressed: onDecrement,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text('${item.quantity}', style: AppTextStyles.billItemQuantity),
                ),
                TQuantityButton(icon: Icons.add, onPressed: onIncrement),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
