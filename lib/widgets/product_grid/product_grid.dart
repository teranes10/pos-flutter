import 'package:flutter/material.dart';
import 'package:my_pos/widgets/product_grid/product_card.dart';
import 'package:my_pos/models/product.dart';

class TProductGrid extends StatelessWidget {
  final List<Product> products;

  const TProductGrid({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 300, mainAxisSpacing: 15, crossAxisSpacing: 15),
      itemCount: products.length * 3,
      itemBuilder: (context, index) {
        final product = products[index % products.length];
        return TProductCard(product: product, onTap: () {});
      },
    );
  }
}
