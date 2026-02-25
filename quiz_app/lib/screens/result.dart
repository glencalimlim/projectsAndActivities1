import 'package:flutter/material.dart';
import 'package:quiz_app/screens/questionScreen.dart';

class resultScreen extends StatelessWidget {
  final int score;
   resultScreen({super.key,required this.score});

  @override
  Widget build(BuildContext context) {
    String message;
    if(score <=5){
      message = "You Failed";
    }
    else if (score <=9){
      message = "That's Good";
    }
    else{
      message="Perfect";
    }
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
              Text("${message}",style: TextStyle(fontSize: 30,fontWeight: FontWeight.w500),),
              Text("${score}/10",style: TextStyle(fontSize: 25,fontWeight: FontWeight.w600,color: Colors.green),),
          SizedBox(
  width: 200,
  height: 50,
  child: ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
    icon: const Icon(Icons.refresh, color: Colors.white), 
    label: const Text(
      "Retry",
      style: TextStyle(fontSize: 18, color: Colors.white),
    ),
    onPressed: () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => questionScreens()),
      );
    },
  ),
),

          ],
        ),
      ),
    );
  }
}