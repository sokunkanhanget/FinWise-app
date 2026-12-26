import 'package:finwise_app/ui/widgets/app_button_navigation_bar.dart';
import 'package:flutter/material.dart';

class AnalysisScreen extends StatefulWidget{

  const AnalysisScreen({super.key});

  @override
  State<AnalysisScreen> createState() => _AnalysisState();
}

class _AnalysisState extends State<AnalysisScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Analysis',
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
            Text('analysis')
          ],
        ),
      ),
    );
  }
}