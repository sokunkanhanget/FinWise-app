import 'package:finwise_app/ui/widgets/app_button_navigation_bar.dart';
import 'package:flutter/material.dart';

class TransactionScreen extends StatefulWidget{

  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionState();
}

class _TransactionState extends State<TransactionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Transaction',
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
            Text('transaction')
          ],
        ),
      ),
    );
  }
}