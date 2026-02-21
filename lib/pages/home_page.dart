import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final int days = 30;
  bringvegetables({int num = 100}) {
    Text('$num');
  }

  @override
  Widget build(BuildContext context) {
    //build ka return type is widget,buildcontext its parameter
    return Scaffold(
      appBar: AppBar(title: Text('Catalog App')),
      body: Column(
        children: [
          Text('$num'),
          ElevatedButton(
  onPressed: () {
      bringvegetables(num: 20); // Make sure this updates state variables
    
  },
  child: Text('Submit'),
),

        ],
      ),
      drawer: Drawer(),
    );
  }
}
