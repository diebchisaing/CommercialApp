import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '/core/auth_service.dart';

class ChangePassPage extends StatelessWidget {
  const ChangePassPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ViewModel(),
      child: Builder(
        builder: (context) {
          final vm = context.watch<ViewModel>();

          return Scaffold(
            extendBodyBehindAppBar: true,
            backgroundColor: Colors.black,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              iconTheme: IconThemeData(color: Colors.white),
              centerTitle: true,
              elevation: 0,
            ),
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
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        //
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                'Reset Password',
                                style: GoogleFonts.gloriaHallelujah(
                                  fontSize: 35,
                                  color: Colors.white,
                                  fontStyle: FontStyle.normal,
                                ),
                              ),
                              SizedBox(height: 25),
                              SizedBox(
                                width: 280,
                                child: TextField(
                                  controller: vm.emailController,
                                  style: TextStyle(color: Colors.white),
                                  decoration: InputDecoration(
                                    labelText: 'Email',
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
                                    prefixIcon: Icon(
                                      Icons.email,
                                      color: Colors.white,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        Icons.clear,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {
                                        vm.emailController.clear();
                                      },
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 25),
                              SizedBox(
                                width: 280,
                                child: TextField(
                                  controller: vm.oldpassController,
                                  style: TextStyle(color: Colors.white),
                                  decoration: InputDecoration(
                                    labelText: 'Current Password',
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
                                    prefixIcon: Icon(
                                      Icons.password,
                                      color: Colors.white,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        Icons.clear,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {
                                        vm.oldpassController.clear();
                                      },
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 25),
                              SizedBox(
                                width: 280,
                                child: TextField(
                                  controller: vm.newpassController,
                                  style: TextStyle(color: Colors.white),
                                  decoration: InputDecoration(
                                    labelText: 'New Password',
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
                                    prefixIcon: Icon(
                                      Icons.lock,
                                      color: Colors.white,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        Icons.clear,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {
                                        vm.newpassController.clear();
                                      },
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 25),
                              Padding(
                                padding: const EdgeInsets.only(right: 20),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.check, color: Colors.white),
                                    SizedBox(width: 10),
                                    Container(
                                      width: 1,
                                      height: 24,
                                      color: Colors.grey[400],
                                    ),
                                    SizedBox(width: 10),
                                    MouseRegion(
                                      cursor: SystemMouseCursors.click,
                                      child: GestureDetector(
                                        onTap: () {
                                          vm.resetPass(context);
                                        },
                                        child: Text(
                                          'Confirm Update',
                                          style: GoogleFonts.karla(
                                            color: Colors.white,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 25),
                              Text(
                                vm.errorMessage,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.karla(
                                  color: const Color.fromARGB(
                                    255,
                                    255,
                                    255,
                                    255,
                                  ),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Add more widgets to the Stack here if needed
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
  final formKey = GlobalKey<FormState>();
  String errorMessage = '';

  final emailController = TextEditingController();
  final oldpassController = TextEditingController();
  final newpassController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    oldpassController.dispose();
    newpassController.dispose();
    super.dispose();
  }

  Future<void> resetPass(BuildContext context) async {
    if (!RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(emailController.text)) {
      errorMessage = 'Please enter a valid email';
      notifyListeners();
      return;
    } else if (oldpassController.text.isEmpty ||
        newpassController.text.isEmpty ||
        emailController.text.isEmpty) {
      errorMessage = 'Please fill in all fields';
      notifyListeners();
    } else if (oldpassController.text == newpassController.text) {
      errorMessage = 'New password must be different from current password';
      notifyListeners();
    } else {
      errorMessage = '';
      notifyListeners();
    }
    try {
      //
      await authServiceNotifier.value!.resetPassword(
        email: emailController.text,
        currentPass: oldpassController.text,
        newPass: newpassController.text,
      );
      errorMessage = 'Password updated successfully';
      notifyListeners();
      popPage(context);
    } on FirebaseAuthException catch (e) {
      errorMessage = 'Failed to update password: ${e.message}';
      notifyListeners();
    }
  }

  void popPage(BuildContext context) {
    Navigator.of(context).pop();
  }
}

void main() {
  runApp(const MaterialApp(home: ChangePassPage()));
}
