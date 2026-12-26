import 'package:flutter/material.dart';

class Summarycard extends StatelessWidget {

  const Summarycard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(

      ),
      child: Column(
        children: [
          Row(
            children: [
              ListTile(
                trailing: Icon(Icons.arrow_upward),
                title: Text('Total Balance'),
                subtitle: Text('',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
              VerticalDivider(
                color: Colors.white,
                thickness: 1,
                width: 15,
              ),
              ListTile(
                trailing: Icon(Icons.arrow_upward),
                title: Text('Total Expense'),
                subtitle: Text('',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.blueAccent,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10,),
        ],
      ),

    );

  }

}