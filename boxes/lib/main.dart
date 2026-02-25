import 'package:flutter/material.dart';

void main() {
   runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Fourboxes(),
   ));
}
class Fourboxes extends StatelessWidget {
  const Fourboxes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  color: Colors.blue,
                  height: 100,
                  width: 100,
                ),
                Container(
                  color: Colors.red,
                  height: 100,
                  width: 100,
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  color: Colors.black,
                  height: 100,
                  width: 100,
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  color: Colors.yellow,
                  height: 100,
                  width: 100,
                ),
                Container(
                  color: Colors.brown,
                  height: 100,
                  width: 70,
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}