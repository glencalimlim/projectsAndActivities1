import 'package:flutter/material.dart';

class Questionscreenapp extends StatefulWidget {
  const Questionscreenapp({super.key});

  @override
  State<Questionscreenapp> createState() => _QuestionscreenappState();
}

class _QuestionscreenappState extends State<Questionscreenapp> {



  List<String> question = [
    "math is major in IT",
    "Computer is made of bamboo",
    "AI means Artificial Intellegence",
    "ChatGpt is ai",
  ];
  List<bool> questionAnswer = [false,false,true,true];
  var questionIndex = 0;
  var score = 0;
  



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Lab Quiz App",style:TextStyle(fontSize: 25,fontWeight: FontWeight.w500,color: Colors.white),),
        backgroundColor: Colors.blue,
      ),
      body: questionIndex >= question.length ? result() : questioning()
    );
  }

  

  Column questioning() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(question[questionIndex]),
        SizedBox(height: 40,),
        Row(
          children: [
            Expanded(child: ElevatedButton(onPressed: (){
              checkAnswer(true);
            }, child: Text('True'))),
            Expanded(child: ElevatedButton(onPressed: (){
              checkAnswer(false);
            }, child: Text('False'))),
          ],
        )
      ],
    );
  }

  Widget result(){
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("$score / 4",style: TextStyle(fontSize: 23,fontWeight: FontWeight.w500),),
          IconButton(onPressed: (){
            Navigator.pop(context);
          }, icon: Icon(Icons.refresh))
        ],
      ),
    );
  }
  
  void checkAnswer(bool answer) {
    setState(() {
      if (answer == questionAnswer[questionIndex]) {
      score++;
    }
    questionIndex++;
    });

  }
}