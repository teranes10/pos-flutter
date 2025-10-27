import 'package:flutter/material.dart';
import 'package:my_pos/widgets/nav_bar/nav_bar_item.dart';

class TNavbar extends StatelessWidget {
  final List<TNavItem> items;
  final double spacing;
  final MainAxisAlignment alignment;

  const TNavbar({super.key, required this.items, this.spacing = 0.0, this.alignment = MainAxisAlignment.spaceAround});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      color: Colors.white,
      child: Row(
        spacing: spacing,
        mainAxisAlignment: alignment,
        children: List.generate(items.length, (index) {
          return items[index];
        }),
      ),
    );
  }
}
