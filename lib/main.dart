import 'package:finwise_app/ui/screen/welcome_screen.dart';
import 'package:finwise_app/ui/widgets/login_form.dart';
import 'package:flutter/material.dart';

void main() {
  runApp( MaterialApp(
    home: Scaffold(
      body: Center(
        debugShowCheckedModeBanner: false,
        child: WelcomeScreen()
      ),
    ),
  ));
}

