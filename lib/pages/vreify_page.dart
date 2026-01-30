import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/pages/login_page.dart';

class VerifyPage extends StatelessWidget {
  const VerifyPage({super.key});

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
                    height: 305,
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
                          height: 75,
                        ),
                        SizedBox(height: 15),
                        Text(
                          'Please check your email for a verification link.',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                        SizedBox(height: 25),
                        Padding(
                          padding: const EdgeInsets.only(right: 25),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  MouseRegion(
                                    cursor: SystemMouseCursors.click,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 1),
                                    ),
                                  ),
                                  SizedBox(width: 50),
                                  MouseRegion(
                                    cursor: SystemMouseCursors.click,
                                    child: Padding(
                                      padding: const EdgeInsets.only(right: 50),
                                      child: GestureDetector(
                                        onTap: () {
                                          // Handle forgot password tap event here
                                          vm.resendVerificationCode(context);
                                        },
                                        child: Text(
                                          'Resend',
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: const Color.fromARGB(
                                              255,
                                              154,
                                              153,
                                              153,
                                            ),
                                            // decoration: TextDecoration.underline,
                                            decorationColor:
                                                const Color.fromARGB(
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
                                          vm.verifyCheck(context);
                                        },
                                        child: Text(
                                          'Cornfirm',
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: const Color.fromARGB(
                                              255,
                                              154,
                                              153,
                                              153,
                                            ),
                                            // decoration: TextDecoration.underline,
                                            decorationColor:
                                                const Color.fromARGB(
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
                            ],
                          ),
                        ),

                        SizedBox(height: 30),
                        Text(
                          //
                          vm.errorMessage,
                          style: TextStyle(color: Colors.white, fontSize: 12),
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

  ViewModel() {
    _autocheckVerificationStatus();
  }

  void _autocheckVerificationStatus() async {
    await Future.delayed(Duration(seconds: 1));
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      try {
        await user.reload();
        user = FirebaseAuth.instance.currentUser;

        if (user!.emailVerified) {
          errorMessage = 'Email already verified.';
          notifyListeners();
        } else {
          errorMessage = 'Email not verified. Please check your email.';
          notifyListeners();
        }
      } catch (e) {
        errorMessage = 'Error checking verification status.';
        notifyListeners();
      }
    }
  }

  final formKey = GlobalKey<FormState>();
  String errorMessage = '';

  void resendVerificationCode(BuildContext context) async {
    // Implement the logic to resend the verification code

    try {
      User? user = FirebaseAuth.instance.currentUser;

      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();
        errorMessage = 'Verification code sent to your email.';
      } else {
        errorMessage = 'User is already verified or not logged in.';
      }
    } catch (e) {
      errorMessage = 'Please try to resend a few seconds later.';
      notifyListeners();
    }
  }

  void verifyCheck(BuildContext context) async {
    // Implement the logic to verify the code
    try {
      User? user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        await user.reload();
        user = FirebaseAuth.instance.currentUser;

        if (user!.emailVerified) {
          // User is verified, navigate to the next page
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => LoginPage()),
          );
        } else {
          errorMessage = 'Email not verified. Please check your email.';
          notifyListeners();
        }
      } else {
        errorMessage = 'User is not logged in.';
        notifyListeners();
      }
    } catch (e) {
      errorMessage = 'Error checking verification status.';
      notifyListeners();
    }
  }
}

void main() {
  runApp(const MaterialApp(home: VerifyPage()));
}
