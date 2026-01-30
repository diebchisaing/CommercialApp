import 'package:flutter/material.dart';
import '/core/auth_service.dart';
import '/pages/home_page.dart';
import '/pages/intro_page.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, this.pageIfnotConnect});

  final Widget? pageIfnotConnect;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: authServiceNotifier,
        builder: (context, authServiceNotifier, child) {
          return StreamBuilder(
            stream: authServiceNotifier!.authStateChanges,
            builder: (context, snapshot) {
              Widget widget;
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasData) {
                widget = HomePage();
              } else {
                widget = pageIfnotConnect ?? const IntroPage();
              }
              return widget;
            },
          );
        },
      ),
    );
  }
}
