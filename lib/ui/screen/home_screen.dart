import 'package:finwise_app/ui/widgets/app_button_navigation_bar.dart';
import 'package:finwise_app/ui/widgets/summaryCard.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget{

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int selectedIndex = 0;

  void onSelectedPressed(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome Back',
          style: TextStyle(
            color: Colors.black
          ),
        ),
        
        actions: [
          IconButton(
            onPressed: () {}, 
            icon: Icon(Icons.notifications)
          ),
        ],
        
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Summarycard(),
          ],
        ),
      ),
      bottomNavigationBar: AppButtonNavigationBar(
        currentIndex: selectedIndex, 
        onTap: onSelectedPressed
      ),
    );
  }
}