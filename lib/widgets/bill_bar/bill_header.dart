import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_colors.dart';
import 'package:my_pos/core/theme/app_text_styles.dart';

class TBillHeader extends StatelessWidget {
  const TBillHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 15, left: 15, right: 15, bottom: 5),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Text('Bill Details', style: AppTextStyles.billTitle),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('#246', style: AppTextStyles.billNumber),
              SizedBox(height: 5),
              Text('Sunday, 28 Oct 2022, 7:45 AM', style: AppTextStyles.billDateTime),
            ],
          ),
        ],
      ),
    );
  }
}
