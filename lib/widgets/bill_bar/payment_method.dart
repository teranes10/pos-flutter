import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_colors.dart';
import 'package:my_pos/core/theme/app_text_styles.dart';

class TPaymentMethod extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const TPaymentMethod({super.key, required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 45,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border, width: 1.5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 24, color: AppColors.iconLight),
          ),
          const SizedBox(height: 2.5),
          Text(label, style: AppTextStyles.paymentMethodLabel),
        ],
      ),
    );
  }
}
