import 'package:flutter/material.dart';
import 'package:my_pos/widgets/app_bar/app_bar.dart';
import 'package:my_pos/widgets/bill_bar/bill_bar.dart';
import 'package:my_pos/widgets/category_bar/category_bar.dart';
import 'package:my_pos/widgets/nav_bar/nav_bar.dart';
import 'package:my_pos/widgets/nav_bar/nav_bar_item.dart';
import 'package:my_pos/widgets/product_grid/product_grid.dart';
import 'package:my_pos/models/product.dart';
import 'package:my_pos/models/cart_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<TNavItem> navItems = [
    TNavItem(icon: Icons.home_rounded, label: 'Home', isActive: true, onTap: () {}),
    TNavItem(icon: Icons.receipt_rounded, label: 'Bills', isActive: false, onTap: () {}),
    TNavItem(icon: Icons.settings, label: 'Settings', isActive: false, onTap: () {}),
  ];

  final List<Product> products = [
    Product(name: 'Farm Villa', price: 8.00, image: 'assets/farm-villa-pizza.png'),
    Product(name: 'Chicken Whooper', price: 14.00, image: 'assets/chicken-whopper.jpg'),
    Product(name: 'Cookie Dough Ice Cream', price: 7.50, image: 'assets/cookie-dough.jpg'),
    Product(name: 'Chocolate Cake', price: 4.50, image: 'assets/chocolate-cake.webp'),
  ];

  final List<CartItem> cartItems = [
    CartItem(name: 'Chicken Whooper', price: 14.00, quantity: 1, image: 'assets/chicken-whopper.jpg'),
    CartItem(name: 'Farm Villa', price: 26.00, quantity: 1, image: 'assets/farm-villa-pizza.png'),
  ];

  @override
  Widget build(BuildContext context) {
    final isWideScreen = MediaQuery.of(context).size.width > 1200;

    return Scaffold(
      key: _scaffoldKey,
      appBar: TAppBar(
        navItems: navItems,
        isWideScreen: isWideScreen,
        onMenuPressed: () => _scaffoldKey.currentState?.openDrawer(),
        onCartPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
      ),
      endDrawer: isWideScreen ? null : TBillBar(cartItems: cartItems),
      bottomNavigationBar: isWideScreen ? null : TNavbar(items: navItems),
      body: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Container(margin: isWideScreen ? EdgeInsets.all(15) : EdgeInsets.only(top: 5, bottom: 10), child: TCategoryBar()),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    child: TProductGrid(products: products),
                  ),
                ),
              ],
            ),
          ),
          if (isWideScreen)
            Container(
              margin: EdgeInsets.only(top: 15),
              child: TBillBar(cartItems: cartItems),
            ),
        ],
      ),
    );
  }
}
