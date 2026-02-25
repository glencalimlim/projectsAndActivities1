import 'package:flutter/material.dart';

class listScreen extends StatefulWidget {
   listScreen({super.key,required this.name});
  final String name;

  @override
  State<listScreen> createState() => _listScreenState();
}

class _listScreenState extends State<listScreen> {
  @override
  Widget build(BuildContext context) {
    var names = widget.name;
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: names.length,
              itemBuilder: (BuildContext context, int index) {
                return Card(
                  child: Text('${names[index]}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}