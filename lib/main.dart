import 'package:finwise_app/ui/screen/main_screen.dart';
import 'package:finwise_app/ui/screen/welcome_screen.dart';
import 'package:finwise_app/ui/widgets/login_form.dart';
import 'package:flutter/material.dart';

void main() {
  runApp( MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      body: Center(
        child: MainScreen()
      ),
    ),
  ));
}

