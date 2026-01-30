import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../components/items_tile.dart';
import '../models/items.dart';
import '../models/cart.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ViewModel(),
      child: Builder(
        builder: (context) {
          final vm = context.watch<ViewModel>();
          return Consumer<Cart>(
            builder: (context, value, child) {
              return Scaffold(
                body: Stack(
                  fit: StackFit.expand,
                  children: [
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
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Image.asset(
                            'lib/Images/login_logo.png',
                            width: 150,
                            height: 120,
                          ),
                          Text(
                            'A place where you can find vintages stuff',
                            style: TextStyle(fontSize: 14, color: Colors.white),
                          ),
                          SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(width: 10),
                              SizedBox(
                                width: 250,
                                child: TextField(
                                  controller: vm.searchController,
                                  style: TextStyle(color: Colors.white),
                                  decoration: InputDecoration(
                                    labelText: 'Search Item',
                                    labelStyle: TextStyle(color: Colors.white),
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 20,
                                      horizontal: 16,
                                    ),
                                    filled: true,
                                    fillColor: Colors.white.withAlpha(
                                      (0.2 * 255).toInt(),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide.none,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        Icons.clear,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {
                                        vm.searchController.clear();
                                        vm.searchItems(context, '');
                                      },
                                    ),
                                  ),
                                  onChanged: (value) {
                                    vm.searchItems(context, value);
                                  },
                                ),
                              ),
                              SizedBox(width: 10),
                              Container(
                                width: 1,
                                height: 24,
                                color: Colors.grey[400],
                              ),
                              SizedBox(width: 10),
                              Icon(Icons.search_rounded, color: Colors.white),
                            ],
                          ),
                          SizedBox(height: 10),
                          Expanded(
                            child: ListView.builder(
                              itemCount: value.getItemList().length,
                              itemBuilder: (context, index) {
                                Items item = value.getItemList()[index];

                                return ItemsTile(
                                  item: item,
                                  onTap: () {
                                    vm.addItemsToCart(context, item);
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Add more widgets to the Stack here if needed
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ViewModel extends ChangeNotifier {
  //

  final TextEditingController searchController = TextEditingController();

  void searchItems(BuildContext context, String query) {
    Provider.of<Cart>(context, listen: false).searchItems(query);
  }

  //add items to cart
  void addItemsToCart(BuildContext context, Items item) {
    Provider.of<Cart>(context, listen: false).addToCart(item);

    // alert the user, items successfully added
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[200],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(1)),
          title: Text('Hayyyo!'),
          content: Text('Item added to cart successfully!'),
        );
      },
    );
  }
}

void main() {
  runApp(const MaterialApp(home: ShopPage()));
}
