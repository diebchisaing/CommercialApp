import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/pages/vreify_page.dart';
import 'forget_pass.dart';
import 'home_page.dart';
import 'register_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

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
                    padding: const EdgeInsets.all(25),
                    height: 525,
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
                        SizedBox(height: 25),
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
                        SizedBox(height: 16),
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
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            MouseRegion(
                              cursor: SystemMouseCursors.click,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 25),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).pushAndRemoveUntil(
                                      MaterialPageRoute(
                                        builder: (context) => RegisterPage(),
                                      ),
                                      (route) => false,
                                    );
                                  },
                                  child: Text(
                                    'Register',
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: const Color.fromARGB(
                                        255,
                                        154,
                                        154,
                                        153,
                                      ),
                                      decorationColor: const Color.fromARGB(
                                        255,
                                        170,
                                        169,
                                        169,
                                      ),
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(width: 50),
                            Container(
                              width: 1,
                              height: 24,
                              color: Colors.grey[400],
                            ),
                            SizedBox(width: 50),
                            MouseRegion(
                              cursor: SystemMouseCursors.click,
                              child: Padding(
                                padding: const EdgeInsets.only(right: 25),
                                child: GestureDetector(
                                  onTap: () {
                                    // Handle forgot password tap event here
                                    // what is pushReplacement meant?
                                    // pushReplacement is used to replace the current route
                                    // with a new one, so the user can't go back to the
                                    // previous route by pressing the back button.
                                    Navigator.of(context).pushReplacement(
                                      MaterialPageRoute(
                                        builder: (context) => ForgetPass(),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    'Password',
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: const Color.fromARGB(
                                        255,
                                        154,
                                        153,
                                        153,
                                      ),
                                      // decoration: TextDecoration.underline,
                                      decorationColor: const Color.fromARGB(
                                        255,
                                        170,
                                        169,
                                        169,
                                      ),
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        SizedBox(
                          width: 225,
                          height: 35,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey[600],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(1),
                              ),
                            ),
                            child: const Text(
                              'LOG IN',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                letterSpacing: 1.5,
                              ),
                            ),
                            onPressed: () {
                              vm.validation(context);
                            },
                          ),
                        ),
                        SizedBox(height: 30),
                        Text(
                          //
                          vm.errorMessage,
                          style: TextStyle(color: Colors.white, fontSize: 14),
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

  final formKey = GlobalKey<FormState>();
  String errorMessage = '';

  @override
  void dispose() {
    passwordController.dispose();
    emailController.dispose();
    super.dispose();
  }

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool visibility = true;
  bool get isObscured => visibility;

  void toggleObscureText() {
    visibility = !visibility;
    notifyListeners();
  }

  Future<void> validation(BuildContext context) async {
    if (!RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(emailController.text)) {
      errorMessage = 'Please enter a valid email address';
      notifyListeners();
    } else if (emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      errorMessage = 'Please fill in all fields';
      notifyListeners();
    } else {
      errorMessage = '';
      notifyListeners();
      await login(context);
    }
  }

  Future<void> login(BuildContext context) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text,
          );
      // Optionally handle successful login here
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (context) => HomePage()),
      // );

      //check if user verify

      User? user = userCredential.user;

      if (user != null) {
        await user.reload();
        user = FirebaseAuth.instance.currentUser;

        if (user?.emailVerified == true) {
          // User is verified, navigate to home page
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePage()),
          );
        } else {
          //send the email verify
          await user?.sendEmailVerification();

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => VerifyPage()),
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'network-request-failed':
          errorMessage = 'Please check your internet connection and try again.';
          break;
        case 'user-not-found':
          errorMessage =
              'No user found with this email address. Please register first.';
          break;
        case 'wrong-password':
          errorMessage = 'Incorrect password. Please try again.';
          break;
        case 'invalid-email':
          errorMessage = 'Please enter a valid email address.';
          break;
        case 'user-disabled':
          errorMessage =
              'This account has been disabled. Please contact support.';
          break;
        case 'too-many-requests':
          errorMessage = 'Too many login attempts. Please try again later.';
          break;
        case 'invalid-credential':
          errorMessage =
              'Invalid email or password. Please check your credentials.';
          break;
        default:
          errorMessage = e.message != null && e.message!.isNotEmpty
              ? e.message!
              : 'Login failed (${e.code}). Please try again.';
      }
      notifyListeners();
    }
  }
}

void main() {
  runApp(const MaterialApp(home: LoginPage()));
}
