import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart.dart';
import '../models/items.dart';

class ItemsTile extends StatelessWidget {
  const ItemsTile({super.key, required this.item, required this.onTap});
  final Items item;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ViewModel(),
      child: Builder(
        builder: (context) {
          return Container(
            margin: EdgeInsets.only(left: 25, top: 8, right: 25, bottom: 8),
            width: 280,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // album pic
                ClipRRect(
                  borderRadius: BorderRadius.circular(1),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 35),
                    child: Image.asset(
                      item.imageUrl,
                      width: 300,
                      height: 290,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // description
                SizedBox(height: 40),
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: 16,
                    left: 8,
                    right: 8,
                    top: 8,
                  ),
                  child: Text(
                    textAlign: TextAlign.center,
                    item.description,
                    style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                  ),
                ),

                SizedBox(height: 25),
                // price + detail
                Padding(
                  padding: const EdgeInsets.only(
                    left: 15,
                    right: 15,
                    bottom: 8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '\$${item.price}',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),

                      // add to cart button with cursor on hover/click
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: () {
                            //when click on this items it will selected this item and pass it to another page
                            Provider.of<Cart>(
                              context,
                              listen: false,
                            ).addToCart(item);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: Colors.black,
                                content: Text(
                                  '${item.name} added to cart,  please check your cart',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.white),
                                ),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: const BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12),
                                bottomRight: Radius.circular(12),
                              ),
                            ),
                            child: Icon(Icons.add, color: Colors.white),
                          ),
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

class ViewModel extends ChangeNotifier {
  //
}
