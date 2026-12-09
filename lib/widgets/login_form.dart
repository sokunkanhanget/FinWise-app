import 'package:flutter/material.dart';
import '../model/login_request.dart';

class LoginForm extends StatefulWidget{
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  @override
  Widget build(BuildContext context) {
    String titleEmail = '';
    String titlePassword = '';

    return Container(
        width: 400,
        height: 500,
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
                Padding(padding: EdgeInsets.all(30) ),
                TextField(
                    decoration: InputDecoration(
                        labelText: 'Email',
                        hintText: 'Input your email'
                    ),
                    onChanged: (value) {
                        setState(() {
                            titleEmail = value;
                        });
                    },
                ),

                SizedBox(height: 20,),

                TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                        labelText: 'Password',
                        hintText: 'Input your password',
                        labelStyle: TextStyle(
                           backgroundColor: Colors.green, 
                        ),
                    ),
                    onChanged: (value) {
                        setState(() {
                            titlePassword = value;
                        });
                    },
                ),

            ],
        ),
    );
  }
}