import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_colors.dart';
import 'package:my_pos/core/theme/app_text_styles.dart';

class TUserProfile extends StatelessWidget {
  const TUserProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(color: AppColors.lightGrey, borderRadius: BorderRadius.circular(40)),
          child: Center(
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(32.5)),
              child: const Icon(Icons.person, size: 40, color: AppColors.textSecondary),
            ),
          ),
        ),
        const SizedBox(width: 7.5),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Troy A. Edwards', style: AppTextStyles.userName),
            const SizedBox(height: 2.5),
            const Text("I'm a Cashier", style: AppTextStyles.userRole),
          ],
        ),
      ],
    );
  }
}
