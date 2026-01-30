import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/core/auth_service.dart';
import '/pages/intro_page.dart';
import '/widget_page/profile_username.dart';
import 'package:google_fonts/google_fonts.dart';

import 'change_pass.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ViewModel(),
      child: Builder(
        builder: (context) {
          final vm = context.watch<ViewModel>();
          return Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(1.0),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // You can add background widgets here if needed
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
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(height: 70),
                        Center(
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            height: 220,
                            width: 550,
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(
                                (0.1 * 255).toInt(),
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(top: 20),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    '😊',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 50,
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    authServiceNotifier
                                            .value
                                            ?.currentUser!
                                            .displayName ??
                                        'No Name Person',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    ' ${authServiceNotifier.value?.currentUser?.email ?? 'No Email'}',
                                    style: TextStyle(color: Colors.grey[500]),
                                  ),
                                  SizedBox(height: 20),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 40),
                        // Padding(
                        //   padding: const EdgeInsets.only(right: 415),
                        //   child: Text(
                        //     'Settings',
                        //     style: TextStyle(
                        //       color: Colors.white,
                        //       fontSize: 25,
                        //       fontWeight: FontWeight.bold,
                        //     ),
                        //   ),
                        // ),
                        SizedBox(height: 20),
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProfileUsernamePage(),
                                ),
                              );
                            },
                            child: SizedBox(
                              width: 550,
                              height: 45,
                              child: Container(
                                // width: 550,
                                // height: 45,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 18.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        'Update username',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 17,
                                        ),
                                      ),
                                      SizedBox(width: 350),
                                      Icon(Icons.edit, color: Colors.white),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChangePassPage(),
                                ),
                              );
                            },
                            child: Container(
                              width: 550,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.00),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 18.0),
                                child: Row(
                                  children: [
                                    Text(
                                      'Change password',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 17,
                                      ),
                                    ),
                                    SizedBox(width: 350),
                                    Icon(Icons.edit, color: Colors.white),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            onTap: () {},
                            child: Container(
                              width: 550,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.00),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 18.0),
                                child: Row(
                                  children: [
                                    Text(
                                      'About this app',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 17,
                                      ),
                                    ),
                                    SizedBox(width: 375),
                                    Icon(Icons.info, color: Colors.white),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            onTap: () {
                              vm.logout(context);
                            },
                            child: Container(
                              width: 550,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.00),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 18.0),
                                child: Row(
                                  children: [
                                    Text(
                                      'Log out',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 17,
                                      ),
                                    ),
                                    SizedBox(width: 430),
                                    Icon(Icons.logout, color: Colors.white),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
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

  void logout(BuildContext context) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color.fromARGB(221, 26, 26, 26),
        title: Text(
          'Comfirm Logout',
          style: GoogleFonts.gloriaHallelujah(
            fontSize: 25,
            color: Colors.white,
            fontStyle: FontStyle.normal,
          ),
        ),
        content: SizedBox(
          width: 350,
          height: 80,
          child: Center(
            child: Text(
              'Are you sure you want to log out?',
              style: TextStyle(color: Colors.white70, fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        actions: [
          TextButton(
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          TextButton(
            child: Text(
              'Log out',
              style: TextStyle(color: Colors.red, fontSize: 16),
            ),
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );

    if (shouldLogout == true) {
      try {
        authServiceNotifier.value?.signOut();
        Navigator.pushAndRemoveUntil(
          context,
          PageRouteBuilder(
            transitionDuration: Duration(milliseconds: 500),
            pageBuilder: (context, animation, secondaryAnimation) =>
                IntroPage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  const begin = Offset(-1.0, 0.0);
                  const end = Offset.zero;
                  const curve = Curves.ease;
                  final tween = Tween(
                    begin: begin,
                    end: end,
                  ).chain(CurveTween(curve: curve));
                  return SlideTransition(
                    position: animation.drive(tween),
                    child: child,
                  );
                },
          ),
          (route) => false,
        );
      } on FirebaseAuthException catch (e) {
        print('Logout error: ${e.message}');
      }
    }
  }
}

void main() {
  runApp(const MaterialApp(home: ProfilePage()));
}
