import 'package:flutter/material.dart';

class Fisrtsscreen extends StatefulWidget {
  const Fisrtsscreen({super.key});

  @override
  State<Fisrtsscreen> createState() => _FisrtsscreenState();
}

class _FisrtsscreenState extends State<Fisrtsscreen> {

  bool isRed = true;
  bool isBlue = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          body: SafeArea(
            child: Container(
              color: Colors.blueGrey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        color: isRed ? Colors.red : Colors.yellow,
                      ),
                       SizedBox(
                        height: 30,
                        width: 30,
                      ),
                      Container(
                        height: 100,
                        width: 100,
                        color: isBlue ? Colors.blue : Colors.green,
                      )
                    ],
                  ),
                   SizedBox(
                        height: 30,
                        width: 30,
                      ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        color: isBlue ? Colors.green : Colors.blue
                      ),
                      SizedBox(
                        height: 30,
                        width: 30,
                      ),
                      Container(
                        height: 100,
                        width: 100,
                        color: isRed ? Colors.yellow : Colors.red,
                      )
                    ],
                  ),
                   SizedBox(
                      height: 30,
                      width: 30,
                    ),
                ElevatedButton(onPressed: (){
                  setState(() {
                    isRed = !isRed;
                    isBlue = !isBlue;
                  });
                }, 
                child: Text('Shuffle'))
                ],
                
              ),
            ),
          ),
    );
  }
}