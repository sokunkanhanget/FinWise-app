import 'package:finwise_app/ui/widgets/app_button_navigation_bar.dart';
import 'package:flutter/material.dart';
import '../widgets/signup_form.dart';
import '../widgets/forgotPassword_form.dart';
import '../screen/login_screen.dart';
import '../screen/signup_screen.dart';
import '../screen/forgotPassword_screen.dart';

class WelcomeScreen extends StatelessWidget {

  const WelcomeScreen({super.key});

  void loginPressed(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()) 
    );
  }

  void signupPressed(BuildContext context) {
    Navigator.push(
      context, 
      MaterialPageRoute(builder: (context) => const SignupScreen())
    );
  }

  void forgetPasswordPressed(BuildContext context) {
    Navigator.push(
      context, MaterialPageRoute(builder: (context) => const ForgotpasswordScreen())
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Image.asset('lib/assets/appLogo.png',
              width: 650,
              height: 600,
            ),
            SizedBox(height: 15,),

            SizedBox(
              child: ElevatedButton(
                onPressed: () => loginPressed(context) , 
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.greenAccent,
                ),
                child: Text('Log In',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                )
              ),
            ),
            SizedBox(height: 14,),

            SizedBox(
              child: ElevatedButton(
                onPressed: () => signupPressed(context) , 
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.greenAccent[100],
                ),
                child: Text('Sign Up',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                )
              ),
            ),
            SizedBox(height: 10,),

            TextButton(
              onPressed: () => forgetPasswordPressed(context), 
              child: Text('Forgot Password?',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.w300,
                ),
              )
            ),   

        ],

      ),

    ));
  }


}