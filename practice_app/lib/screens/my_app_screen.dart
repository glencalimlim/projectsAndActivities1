import 'package:flutter/material.dart';

class screen_app extends StatefulWidget {
  const screen_app({super.key});

  @override
  State<screen_app> createState() => _screen_appState();
}

class _screen_appState extends State<screen_app> {

 bool isGreen = true;
 bool display = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: Text('Change color',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
       ),
       body: SafeArea(
         child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                display ?  Container(
                  height: 90,
                  width: 90,
                  color: Colors.amber,
                ) :  Container(
                  height: 90,
                  width: 90,
                  color: Colors.blue,
                ),
            Container(
              height: 90,
              width: 90,
              color: isGreen ? Colors.green : Colors.red,
            )
            ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: colorChange,
                 child: Text('Change')),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 90,
                  width: 90,
                  color:isGreen ? Colors.red : Colors.green,
                ),
                display ?  Container(
                  height: 90,
                  width: 90,
                  color: Colors.blue,
                ) :  Container(
                  height: 90,
                  width: 90,
                  color: Colors.amber,
                ),
                
              ],
            ),
          ],       
         ), 
       ),
    );
  }

  void colorChange() {
    setState(() {
      isGreen = !isGreen;
      display = !display;
    });
  }
}