import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/models/items.dart';
import '/models/cart.dart';
import '/components/cart_items.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ViewModel(),
      child: Builder(
        builder: (context) {
          // final vm = context.watch<ViewModel>();

          return Consumer<Cart>(
            builder: (context, value, child) => Stack(
              fit: StackFit.expand,
              children: [
                // You can add a background widget here if needed, e.g.:
                // Positioned.fill(child: Container(color: Colors.black)),
                SizedBox(height: 1),
                Image.asset('lib/Images/shop_bg.jpg', fit: BoxFit.cover),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withAlpha((0.8 * 255).toInt()),
                        Colors.black.withAlpha((0.8 * 255).toInt()),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 25.0, right: 25.0),
                  child: Column(
                    children: [
                      Image.asset(
                        'lib/Images/login_logo.png',
                        width: 150,
                        height: 120,
                      ),
                      Text(
                        'My Cart',
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                      const SizedBox(height: 20),
                      Expanded(
                        child: ListView.builder(
                          itemCount: value.getCart().length,
                          itemBuilder: (context, index) {
                            Items individualItem = value.getCart()[index];
                            return CartItem(item: individualItem);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ViewModel extends ChangeNotifier {}

void main() {
  runApp(const MaterialApp(home: CartPage()));
}
