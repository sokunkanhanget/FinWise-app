import 'package:flutter/material.dart';
import '../widgets/forgotPassword_form.dart';

class ForgotpasswordScreen extends StatelessWidget{
  const ForgotpasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: 
      SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 400,
                height: 200,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.greenAccent,

                ),
                child: Text('Forgot Password',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),
              ),


              ForgotpasswordForm(),              
            ],
          ),
        ),
      ),
    );
  }

}