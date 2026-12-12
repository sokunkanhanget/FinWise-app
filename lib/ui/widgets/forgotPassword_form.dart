import 'package:flutter/material.dart';

class ForgotpasswordForm extends StatefulWidget {
  const ForgotpasswordForm({super.key});

  @override
  State<StatefulWidget> createState() => _ForgotpasswordFormState();
}

class _ForgotpasswordFormState extends State<ForgotpasswordForm> {

  void nextStepPressed() {

  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text('Reset Password?',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 8,),

          Text('Reset Password?',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w100,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 8,),

          Text('Enter Email Address',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w200,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 8,),
          TextField(
            decoration: InputDecoration(
              hintText: 'example@gmail.com',

              filled: true,
              fillColor: Colors.greenAccent,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              )
            ),
          ),
          SizedBox(height: 8,),

          SizedBox(
            width: 200,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.greenAccent,
              ),
              onPressed: nextStepPressed, 
              child: Text('Next Step',
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.black,
                ),
              )
            ),
          )
          
        ],
      ),
    );
  }

}
