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