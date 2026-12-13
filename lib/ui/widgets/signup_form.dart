import 'package:flutter/material.dart';

class SignupForm extends StatefulWidget{
  const SignupForm({super.key});

  @override
  State<StatefulWidget> createState() => _SignupFormState();

}

class _SignupFormState extends State<SignupForm> {
  String titleName= '';
  String titleEmail = '';
  String phoneNumber = '';
  String titlePassword = '';
  bool _isPasswordHidden = true;

  void signupPressed() {
    print('You are successfully sign up your account.');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 400,
        height: 900,
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
                Padding(padding: EdgeInsets.all(30) ),
                Text('Full Name',
                    style: TextStyle(
                        fontSize: 22,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                    ),
                ),
                SizedBox(height: 8,),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Full Name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),

                    filled: true,
                    fillColor: Colors.greenAccent,

                  ),
                ),
                SizedBox(height: 20,),

                Text('Phone Number',
                    style: TextStyle(
                        fontSize: 22,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                    ),
                ),
                SizedBox(height: 8,),
                TextField(
                  decoration: InputDecoration(
                    hintText: '0xx xxx xxx',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),

                    filled: true,
                    fillColor: Colors.greenAccent,

                  ),
                ),
                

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
                SizedBox(height: 8,),

                Text('Confirm Password',
                    style: TextStyle(
                        fontSize: 22,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                    ),
                ),
                TextField(
                    obscureText: _isPasswordHidden,
                    decoration: InputDecoration(
                        hintText: 'Confirm Your Password',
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
                SizedBox(height: 10,),

                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () =>  signupPressed() , 
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: Text('Sign Up',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ),

                ),

                SizedBox(height: 20,),
            
            ],
        ),
    );
  }
}