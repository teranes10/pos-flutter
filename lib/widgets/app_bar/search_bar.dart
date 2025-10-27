import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_colors.dart';
import 'package:my_pos/core/theme/app_text_styles.dart';

class TSearchBar extends StatelessWidget {
  const TSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 450),
      margin: const EdgeInsets.symmetric(horizontal: 7.5),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search Categories or Menu...',
          hintStyle: AppTextStyles.searchHint,
          filled: true,
          fillColor: AppColors.lightGrey,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(7.5), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7.5),
        ),
      ),
    );
  }
}
