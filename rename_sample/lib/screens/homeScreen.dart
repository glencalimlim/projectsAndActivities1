import 'package:flutter/material.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('home'),
      ),
      body: Column(
        children: [
          Container(
            height: 50,
            width: 200,
            
            color: Colors.amberAccent,
            child: Text("Calories"),
          )
        ],
      ),
    );
  }
}