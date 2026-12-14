import 'package:finwise_app/ui/screen/analysis_screen.dart';
import 'package:finwise_app/ui/screen/home_screen.dart';
import 'package:finwise_app/ui/screen/transaction_screen.dart';
import 'package:finwise_app/ui/widgets/app_button_navigation_bar.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget{

  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int currentIndex = 0;

  final List<Widget> screens = [
    const HomeScreen(),
    const AnalysisScreen(),
    const TransactionScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('Main screen'),
            SizedBox(height: 8,),
            
          ],
        ),
      ),
      bottomNavigationBar: AppButtonNavigationBar(
        currentIndex: currentIndex, 
          onTap: (index) {
          currentIndex = index;
          }
      ),

    );
  }
}