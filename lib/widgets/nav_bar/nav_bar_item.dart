import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_colors.dart';
import 'package:my_pos/core/theme/app_text_styles.dart';

class TNavItem extends StatelessWidget {
  final VoidCallback? onTap;
  final bool isActive;
  final IconData icon;
  final String? label;

  const TNavItem({super.key, this.onTap, this.isActive = false, required this.icon, this.label});

  TNavItem copyWith({VoidCallback? onTap, bool? isActive, IconData? icon, String? label}) {
    return TNavItem(onTap: onTap ?? this.onTap, isActive: isActive ?? this.isActive, icon: icon ?? this.icon, label: label ?? this.label);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isActive ? AppColors.categoryBackground : Colors.transparent,
      borderRadius: BorderRadius.circular(25),
      child: InkWell(
        borderRadius: BorderRadius.circular(25),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Icon(icon, size: 20, color: isActive ? AppColors.primary : AppColors.textSecondary),
              if (isActive) const SizedBox(width: 7.5),
              if (isActive) Text(label ?? '', style: AppTextStyles.navLabel),
              if (isActive) const SizedBox(width: 7.5),
            ],
          ),
        ),
      ),
    );
  }
}
