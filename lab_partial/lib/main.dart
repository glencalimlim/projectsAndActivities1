import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(home: labQuiz(),));
}

class labQuiz extends StatefulWidget {
  const labQuiz({super.key});

  @override
  State<labQuiz> createState() => _labQuizState();
}

class _labQuizState extends State<labQuiz> {

  var start = TextEditingController();
  var end = TextEditingController();
  var inc = TextEditingController();
  int answer = 0;
  int sum = 0;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("PARTIAL LABQUIZ"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 50,),
            TextField(
              controller: start,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              label: Text("start")
              ),
            ),
            TextField(
              controller: end,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              label: Text("end")
              ),
            ),
            TextField(
              controller: inc,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              label: Text("increment")
              ),
            ),
            ElevatedButton(onPressed: (){
              setState(() {
                var newStart = int.parse(start.text);
                var newEnd = int.parse(end.text);
                var newInc = int.parse(inc.text);
                for (int i = newStart; i <= newEnd; i++) {

                  newStart = i + newInc;
                  
                  
                  sum++;
                }
              });
            }, child: Text("add"),),
            Text("${sum.toString()}"),
          ],
        ),
      ),
    );
  }
}