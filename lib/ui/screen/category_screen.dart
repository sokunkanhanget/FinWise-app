import 'package:flutter/material.dart';

class CategoryScreen extends StatelessWidget {

  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Categories',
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

    );    
  }

}