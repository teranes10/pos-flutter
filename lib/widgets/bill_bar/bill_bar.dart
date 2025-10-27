import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_dimensions.dart';
import 'package:my_pos/widgets/bill_bar/bill_footer.dart';
import 'package:my_pos/widgets/bill_bar/bill_header.dart';
import 'package:my_pos/widgets/bill_bar/bill_item.dart';
import 'package:my_pos/core/theme/app_colors.dart';
import 'package:my_pos/models/cart_item.dart';

class TBillBar extends StatelessWidget {
  final List<CartItem> cartItems;

  const TBillBar({super.key, required this.cartItems});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 325,
      decoration: BoxDecoration(color: AppColors.cardBackground, borderRadius: BorderRadius.all(AppDimensions.cardBorderRadius)),
      child: Column(
        children: [
          const TBillHeader(),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: cartItems.length + 1, // items + footer
              itemBuilder: (context, index) {
                if (index < cartItems.length) {
                  return TBillItem(item: cartItems[index], onRemove: () {}, onIncrement: () {}, onDecrement: () {});
                } else {
                  return TBillFooter(onPlaceOrder: () {});
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
