import 'package:finwise_app/ui/screen/forgotPassword_screen.dart';
import 'package:finwise_app/ui/screen/signup_screen.dart';
import 'package:flutter/material.dart';
import '../../model/login_request.dart';
import 'signup_form.dart';
import 'forgotPassword_form.dart';


class LoginForm extends StatefulWidget{
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
    
    String titleEmail = '';
    String titlePassword = '';
    bool _isPasswordHidden = true;

    void loginPressed() {
      print("Your are successfully log in your existing account.");
    }

    void signupPressed(BuildContext context) {
      Navigator.push(
        context, 
        MaterialPageRoute(
            builder: ((context) => const SignupScreen())
        )
      );
    }

    void forgetPasswordPressed(BuildContext context) {
      Navigator.push(
        context, 
        MaterialPageRoute(
            builder: ((context) => const ForgotpasswordScreen())
        )
      );
    }
    

  @override
  Widget build(BuildContext context) {

    return Container(
        width: 650,
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
                Padding(padding: EdgeInsets.all(30) ),
                Text('Email',
                    style: TextStyle(
                        fontSize: 22,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                    ),
                ),
                SizedBox(height: 8,),
                TextField(
                    
                    decoration: InputDecoration(
                        hintText: 'example@gmail.com',

                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                        ),

                        filled: true,
                        fillColor: Colors.greenAccent,
                    ),
                    onChanged: (value) {
                        setState(() {
                            titleEmail = value;
                        });
                    },
                ),

                SizedBox(height: 20,),

                Text('Password',
                    style: TextStyle(
                        fontSize: 22,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                    ),
                ),
                SizedBox(height: 8,),
                TextField(
                    obscureText: _isPasswordHidden,
                    decoration: InputDecoration(
                        hintText: 'Input your password',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                        ),

                        filled: true,
                        fillColor: Colors.greenAccent,

                        suffixIcon: IconButton(
                            onPressed: () {
                                setState(() {
                                  _isPasswordHidden =  !_isPasswordHidden;
                                });
                            }, 
                            icon: Icon( _isPasswordHidden ? Icons.visibility_off : Icons.visibility,),
                        ),

                    ),
                    onChanged: (value) {
                        setState(() {
                            titlePassword = value;
                        });
                    },
                ),

                SizedBox(height: 20,),
                Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                        Padding(padding: EdgeInsets.only(left: 500, top: 20)),
                        
                        ElevatedButton(
                            onPressed: loginPressed, 
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.greenAccent[500],

                            ),
                            child: Text('Log In',
                                style: TextStyle(
                                    fontSize: 25,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                    
                                ),
                            
                            )
                        ),
                        SizedBox(height: 15,),

                        TextButton(
                            onPressed: () => forgetPasswordPressed(context) , 
                            child: Text('Forget Password?',
                                style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.grey,

                                   
                                ),
                            )
                        ),

                        SizedBox(height: 15,),

                        SizedBox(
                            width: 200,
                            height: 50,
                            child: ElevatedButton(
                                onPressed: () => signupPressed(context) , 
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.grey
                                ),
                                child: Text('Sign Up',
                                    style: TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black,
                                    ),
                                )
                            ),
                        )
                    ],
                ),

            ],
        ),
    );
  }
}