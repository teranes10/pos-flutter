import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_colors.dart';
import 'package:my_pos/core/theme/app_text_styles.dart';

class TSidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const TSidebarItem({super.key, required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.navBackground,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          width: 80,
          height: 80,
          padding: const EdgeInsets.all(5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 28, color: AppColors.iconInactive),
              const SizedBox(height: 5),
              Text(label, style: AppTextStyles.navLabel),
            ],
          ),
        ),
      ),
    );
  }
}
