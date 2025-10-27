import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_colors.dart';

class TQuantityButton extends StatelessWidget {
  final IconData icon;
  final Color background;
  final Color color;
  final VoidCallback onPressed;

  const TQuantityButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.background = AppColors.secondary,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.all(3.5),
          child: Icon(icon, size: 10, color: color),
        ),
      ),
    );
  }
}
