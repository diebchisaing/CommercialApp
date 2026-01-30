import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'login_page.dart';
import 'vreify_page.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ViewModel(),
      child: Builder(
        builder: (context) {
          final vm = context.watch<ViewModel>();

          return Scaffold(
            body: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset('lib/Images/intro_bg.jpg', fit: BoxFit.cover),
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
                  child: Container(
                    padding: const EdgeInsets.all(40),
                    height: 540,
                    width: 450,
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha((0.2 * 255).toInt()),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image(
                          image: AssetImage('lib/Images/login_logo.png'),
                          height: 100,
                        ),

                        SizedBox(
                          width: 250,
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
                                icon: Icon(Icons.clear, color: Colors.white),
                                onPressed: () {
                                  vm.emailController.clear();
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 25),
                        SizedBox(
                          width: 250,
                          child: TextField(
                            obscureText: vm.visibility,
                            controller: vm.passwordController,
                            style: TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              labelText: 'Password',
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
                              prefixIcon: Icon(Icons.lock, color: Colors.white),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  vm.visibility
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  vm.toggleObscureText();
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 25),
                        SizedBox(
                          width: 250,
                          child: TextField(
                            obscureText: vm.visibility,
                            controller: vm.confirmController,
                            style: TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              labelText: 'Confirm Password',
                              labelStyle: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                              ),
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
                                Icons.check_circle,
                                color: Colors.white,
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  vm.visibility
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  vm.toggleObscureText();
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
                              IconButton(
                                onPressed: () {
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    PageRouteBuilder(
                                      transitionDuration: Duration(
                                        milliseconds: 500,
                                      ),
                                      pageBuilder:
                                          (
                                            context,
                                            animation,
                                            secondaryAnimation,
                                          ) => LoginPage(),
                                      transitionsBuilder:
                                          (
                                            context,
                                            animation,
                                            secondaryAnimation,
                                            child,
                                          ) {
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
                                },
                                icon: Icon(
                                  Icons.arrow_back,
                                  color: Colors.white,
                                ),
                              ),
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
                                    vm.validation(context);
                                  },
                                  child: Text(
                                    'Create Account',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          vm.errorMessage,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color.fromARGB(255, 255, 255, 255),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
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

  Future<void> checkEmailVerification(BuildContext context) async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await user.reload();
      if (user.emailVerified) {
        errorMessage = 'Email verified successfully, now you can log in.';
        notifyListeners();
      } else {
        errorMessage = 'Email not verified yet. Please check your inbox.';
        notifyListeners();
      }
    }
  }

  //
  bool visibility = true;
  bool get isObscured => visibility;

  void toggleObscureText() {
    visibility = !visibility;
    notifyListeners();
  }

  @override
  void dispose() {
    passwordController.dispose();
    emailController.dispose();
    super.dispose();
  }

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  String errorMessage = '';

  void validation(BuildContext context) async {
    if (!RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(emailController.text)) {
      errorMessage = 'Please enter a valid email';
      notifyListeners();
      return;
    }
    if (emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmController.text.isEmpty) {
      errorMessage = 'Please fill all fields';
      notifyListeners();
      return;
    }
    if (passwordController.text.length < 8) {
      errorMessage = 'Password must be at least 8 characters';
      notifyListeners();
      return;
    }
    if (passwordController.text != confirmController.text) {
      errorMessage = 'Passwords do not match';
      notifyListeners();
      return;
    } else {
      errorMessage = '';
      notifyListeners();

      register(context);
    }
  }

  void register(BuildContext context) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text,
          );

      if (userCredential.user != null) {
        // User registration successful

        await userCredential.user?.sendEmailVerification();

        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => VerifyPage()),
        );
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'network-request-failed') {
        errorMessage = 'Please check your internet connection and try again.';
      } else {
        errorMessage = e.message != null && e.message!.isNotEmpty
            ? 'Registration failed: ${e.message}'
            : 'Registration failed (${e.code}). Please try again.';
      }
      notifyListeners();
    }
  }
}

void main() {
  runApp(const MaterialApp(home: RegisterPage()));
}
