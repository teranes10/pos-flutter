import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_dimensions.dart';
import 'package:my_pos/widgets/side_bar/side_bar_item.dart';
import 'package:my_pos/core/theme/app_colors.dart';

class TSideBar extends StatelessWidget {
  const TSideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 225,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(color: AppColors.cardBackground, borderRadius: BorderRadius.all(AppDimensions.cardBorderRadius)),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  TSidebarItem(icon: Icons.home, label: 'Home', onTap: () {}),
                  TSidebarItem(icon: Icons.shopping_bag, label: 'Order', onTap: () {}),
                  TSidebarItem(icon: Icons.restaurant_menu, label: 'Menu', onTap: () {}),
                  TSidebarItem(icon: Icons.account_balance_wallet, label: 'Wallet', onTap: () {}),
                  TSidebarItem(icon: Icons.history, label: 'History', onTap: () {}),
                  TSidebarItem(icon: Icons.local_offer, label: 'Promos', onTap: () {}),
                  TSidebarItem(icon: Icons.receipt, label: 'Bills', onTap: () {}),
                  TSidebarItem(icon: Icons.settings, label: 'Settings', onTap: () {}),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
