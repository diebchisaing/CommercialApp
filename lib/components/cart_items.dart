import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart.dart';
import '../models/items.dart';

class CartItem extends StatelessWidget {
  const CartItem({super.key, required this.item});
  final Items item;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ViewModel(),
      child: Builder(
        builder: (context) {
          final vm = context.watch<ViewModel>();
          return SizedBox(
            width: 350,
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 5,
                  ),
                ],
              ),
              child: ListTile(
                //
                leading: Image.asset(item.imageUrl),
                title: Text(
                  item.name,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('\$${item.price}'),
                trailing: IconButton(
                  onPressed: () {
                    // Handle delete action
                    vm.removeFromCart(context, item);
                  },
                  icon: Icon(Icons.delete, color: Colors.black),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class ViewModel extends ChangeNotifier {
  //
  void removeFromCart(BuildContext context, Items item) {
    // Logic to remove the item from the cart
    Provider.of<Cart>(context, listen: false).removeFromCart(item);
  }
}
