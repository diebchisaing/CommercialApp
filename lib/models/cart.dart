import 'package:flutter/material.dart';
import 'items.dart';

class Cart extends ChangeNotifier {
  final List<Items> _allItems = [
    Items(
      name: 'College Dropout',
      description:
          'College Dropout is the debut studio album by American rapper Kanye West. It was released on February 10, 2004',
      price: '70',
      imageUrl: 'lib/Images/album1.jpg',
    ),
    Items(
      name: 'Yeezus',
      description:
          'Yeezus is the sixth studio album by American rapper Kanye West. It was released on June 18, 2013',
      price: '68',
      imageUrl: 'lib/Images/album2.jpg',
    ),
    Items(
      name: 'Graduation',
      description:
          'Graduation is the third studio album by American rapper Kanye West. It was released on September 11, 2007',
      price: '65',
      imageUrl: 'lib/Images/album3.jpg',
    ),
    Items(
      name: 'Ye',
      description:
          'Ye is the eighth studio album by American rapper Kanye West. It was released on June 1, 2018',
      price: '85',
      imageUrl: 'lib/Images/album4.jpg',
    ),
    Items(
      name: 'Late Registration',
      description:
          'Late Registration is the second studio album by the American rapper Kanye West. It was released on August 30, 2005',
      price: '67',
      imageUrl: 'lib/Images/album5.jpg',
    ),
  ];

  List<Items> mySpa = [];

  Cart() {
    mySpa = List.from(_allItems); // Initialize with all items
  }

  //search items
  void searchItems(String query) {
    if (query.isEmpty) {
      // Show all items when search is empty
      mySpa = List.from(_allItems);
    } else {
      // Filter items based on search query
      mySpa = _allItems.where((item) {
        return item.name.toLowerCase().contains(query.toLowerCase()) ||
            item.description.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners(); // Notify UI to rebuild
  }

  // list of items in user cart

  List<Items> userCart = [];

  // get list of items for sale

  List<Items> getItemList() {
    return mySpa;
  }

  // get cart

  List<Items> getCart() {
    return userCart;
  }

  // add items to cart

  void addToCart(Items item) {
    userCart.add(item);
    notifyListeners();
  }

  // remove items from cart

  void removeFromCart(Items item) {
    userCart.remove(item);
    notifyListeners();
  }
}
