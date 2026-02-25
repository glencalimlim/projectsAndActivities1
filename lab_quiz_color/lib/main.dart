import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(
    home: labQuiz(),
  ));  
}

class labQuiz extends StatefulWidget {
  const labQuiz({super.key});

  @override
  State<labQuiz> createState() => _labQuizState();
}

class _labQuizState extends State<labQuiz> {
    var color1 = Colors.red;
    var color2 = Colors.blue;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lab Quiz"),backgroundColor: Colors.blue,centerTitle: true,),
      body: Column(
        children: [
          SizedBox(
            height: 25,
          ),
          Row(
            children: [
              Expanded(child: ElevatedButton(onPressed: (){
                setState(() {
                  color1 = Colors.blue;
                  color2 = Colors.red;
                });
              }, child: Text("Btn1",style: TextStyle(color: Colors.black),))),
              Expanded(child: ElevatedButton(onPressed: (){
                setState(() {
                  color1 = Colors.red;
                 color2 = Colors.blue;
                });
                 
              }, child: Text("Btn2",style: TextStyle(color: Colors.black),))),
            ],
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(child: Container(color: color1,)),
                Expanded(child: Container(color: color2,))
              ],
            ),
          )
        ],
      ),
    );
  }
}