import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_colors.dart';
import 'package:my_pos/widgets/app_bar/search_bar.dart';
import 'package:my_pos/widgets/app_bar/user_profile.dart';
import 'package:my_pos/widgets/common/icon_button.dart';
import 'package:my_pos/core/theme/app_text_styles.dart';
import 'package:my_pos/widgets/nav_bar/nav_bar.dart';
import 'package:my_pos/widgets/nav_bar/nav_bar_item.dart';

class TAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isWideScreen;
  final VoidCallback onMenuPressed;
  final VoidCallback onCartPressed;
  final List<TNavItem> navItems;

  const TAppBar({super.key, required this.isWideScreen, required this.onMenuPressed, required this.onCartPressed, required this.navItems});

  @override
  Size get preferredSize => Size.fromHeight(isWideScreen ? 70 : 125);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Container(
        color: AppColors.cardBackground,
        padding: EdgeInsets.symmetric(horizontal: isWideScreen ? 25 : 10, vertical: 5),
        child: SafeArea(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildLogo(),
                  if (isWideScreen) _buildSearchSection(),
                  if (isWideScreen) TNavbar(items: navItems, spacing: 10),
                  if (isWideScreen) const TUserProfile(),

                  if (!isWideScreen)
                    IconButton(
                      icon: const Icon(Icons.shopping_cart, color: AppColors.textSecondary),
                      onPressed: onCartPressed,
                    ),
                ],
              ),
              if (!isWideScreen) ...[const SizedBox(height: 10), _buildMobileSearchSection()],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Row(
      children: [
        if (!isWideScreen)
          IconButton(
            icon: const Icon(Icons.menu, color: AppColors.textSecondary),
            onPressed: onMenuPressed,
          ),
        if (!isWideScreen) const SizedBox(width: 5),
        const Icon(Icons.restaurant, size: 45, color: AppColors.primary),
        const SizedBox(width: 7.5),
        const Text('Pizza', style: AppTextStyles.logo),
      ],
    );
  }

  Widget _buildSearchSection() {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const TSearchBar(),
          TIconButton(icon: Icons.qr_code_scanner, onPressed: () {}),
          TIconButton(icon: Icons.notifications, onPressed: () {}),
        ],
      ),
    );
  }

  Widget _buildMobileSearchSection() {
    return Row(
      children: [
        const Expanded(child: TSearchBar()),
        TIconButton(icon: Icons.qr_code_scanner, onPressed: () {}),
        TIconButton(icon: Icons.notifications, onPressed: () {}),
      ],
    );
  }
}
