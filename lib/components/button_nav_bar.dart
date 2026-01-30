import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class ButtonNavBar extends StatelessWidget {
  final void Function(int)? onTapChange;
  const ButtonNavBar({super.key, required this.onTapChange});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ViewModel(),
      child: Builder(
        builder: (context) {
          // final vm = context.watch<ViewModel>();

          return Container(
            color: Colors.transparent, // Make the container fully transparent
            padding: EdgeInsets.symmetric(vertical: 20),
            child: GNav(
              mainAxisAlignment: MainAxisAlignment.center,
              color: const Color.fromARGB(255, 254, 254, 254),
              activeColor: const Color.fromARGB(255, 255, 255, 255),
              tabActiveBorder: Border.all(
                color: const Color.fromARGB(255, 255, 255, 255),
              ),
              tabBackgroundColor:
                  Colors.transparent, // Make tab background transparent
              tabBorderRadius: 16,
              backgroundColor:
                  Colors.transparent, // Make GNav background transparent
              onTabChange: (value) {
                onTapChange!(value);
              },
              tabs: const [
                GButton(icon: Icons.home, text: 'Shop'),
                GButton(icon: Icons.shopping_bag_rounded, text: 'Cart'),
                GButton(icon: Icons.person, text: 'Profile'),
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
