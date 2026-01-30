// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../components/button_nav_bar.dart';
import '../widget_page/cart_page.dart';
import '../widget_page/profile_page.dart';
import '../widget_page/shop_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ViewModel(),
      child: Builder(
        builder: (context) {
          final vm = context.watch<ViewModel>();
          return Scaffold(
            backgroundColor: Colors.black,
            body: vm.pages[vm.selectedIndex],
            bottomNavigationBar: ButtonNavBar(
              onTapChange: (index) {
                // Handle bottom navigation tap
                vm.navigateBottomBar(index);
              },
            ),
          );
        },
      ),
    );
  }
}

class ViewModel extends ChangeNotifier {
  //

  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  List<Widget> get pages => _pages;

  void navigateBottomBar(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  final List<Widget> _pages = [
    // Add your pages here
    ShopPage(),
    CartPage(),
    ProfilePage(),
  ];
}

void main() {
  runApp(const MaterialApp(home: HomePage()));
}
