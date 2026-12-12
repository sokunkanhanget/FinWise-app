import 'package:flutter/material.dart';
import '../widgets/login_form.dart';
import '../widgets/signup_form.dart';
import '../widgets/forgotPassword_form.dart';

class WelcomeScreen extends StatelessWidget {

  void loginPressed(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginForm()) 
    );
  }

  void signupPressed(BuildContext context) {
    Navigator.push(
      context, 
      MaterialPageRoute(builder: (context) => const SignupForm())
    );
  }

  void forgetPasswordPressed(BuildContext context) {
    Navigator.push(
      context, MaterialPageRoute(builder: (context) => const ForgotpasswordForm())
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
                    fontWeight: FontWeight.w300,
                  ),
                )
              ),
            ),
            SizedBox(height: 10,),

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
                    fontWeight: FontWeight.w300,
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