import 'package:flutter/material.dart';
import 'package:my_pos/core/theme/app_colors.dart';

class TIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? iconColor;

  const TIconButton({super.key, required this.icon, required this.onPressed, this.backgroundColor, this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(7.5),
      child: Material(
        color: backgroundColor ?? AppColors.secondary,
        borderRadius: BorderRadius.circular(7.5),
        child: InkWell(
          borderRadius: BorderRadius.circular(7.5),
          onTap: onPressed,
          child: Container(
            padding: const EdgeInsets.all(10),
            child: Icon(icon, color: iconColor ?? AppColors.white, size: 20),
          ),
        ),
      ),
    );
  }
}
