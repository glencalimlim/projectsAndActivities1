import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(home: labExam(),));
}

class labExam extends StatefulWidget {
  const labExam({super.key});

  @override
  State<labExam> createState() => _labExamState();
}

class _labExamState extends State<labExam> {

  var startCntrl = TextEditingController();
  var endCntrl = TextEditingController();
  var average ;
  var oneToTree = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                 Expanded(
              child: TextField(
                controller: startCntrl,
                decoration: InputDecoration(
                  label: Text("start"),
                border: OutlineInputBorder()
              ),),
            ),
             Expanded(
              child: TextField(
                controller: endCntrl,
                decoration: InputDecoration(
                  label: Text("end"),
                border: OutlineInputBorder()
              ),
              ),
            ),
              ],
              
            ),
           Row(
             children: [
               Expanded(child: ElevatedButton(onPressed: computeAverage, child: Text("SHOWN"))),
             ],
           ),
           Text("${average}"),
           SizedBox(
            height: 30,
           ),
            Text(oneToTree)
          ],
        ),
      ),
    );
  }
  void computeAverage() {

    var start = int.parse(startCntrl.text);
    var end = int.parse(endCntrl.text);
    int storeNum = 0;
    int count = 0;
    List number = [];
    setState(() {
      for (var i = start; i <= end; i++) {
        storeNum += i;
        count++;
        number.add(i);
      }
      number.toString().split("");
      oneToTree = number.join("\n");
      average = storeNum / count;
      
    });
      start > end ? ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("invalid"))) : "";

      


  }
}