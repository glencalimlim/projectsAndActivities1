import 'package:flutter/material.dart';
import 'package:quiz_app/model/questionData.dart';
import 'package:quiz_app/screens/result.dart';

class questionScreens extends StatefulWidget {
   questionScreens({super.key});

  @override
  State<questionScreens> createState() => _questionScreensState();
}

class _questionScreensState extends State<questionScreens> {
    
    late List<dynamic> shuffledQuestion;
    var currentQuestionIndex = 0;
    var score = 0;


  @override
  void initState() {
    super.initState();
    appQuestions.shuffle();
    shuffledQuestion = appQuestions.take(10).toList();
    
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = shuffledQuestion[currentQuestionIndex];
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: Text('Trading Quiz App',style: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w500,
          color: Colors.white
        ),),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 50),
            Text("${currentQuestion.questionText}",style: TextStyle(fontSize: 20),),
            SizedBox(height: 30),
            for(int i = 0; i < currentQuestion.options.length; i++)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsetsDirectional.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10),),
                  ),
                  onPressed: (){checkAnswer(i);}, child: Text("${currentQuestion.options[i]}",style: TextStyle(color: Colors.white),),),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void checkAnswer(int selectedIndex) {
    final currentQuestion = shuffledQuestion[currentQuestionIndex];
    if(selectedIndex == currentQuestion.answerIndex){
      score++;
    }
    setState(() {
      if(currentQuestionIndex < shuffledQuestion.length-1){
          currentQuestionIndex++;
      }
      else{
        Navigator.push(context, MaterialPageRoute(builder: (ctx)=>resultScreen(score: score),),);
          }
    });
  }
}