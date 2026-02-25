
import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(
    home: labExam(),
    debugShowCheckedModeBanner: false,
  ));
}

class labExam extends StatefulWidget {
  const labExam({super.key});

  @override
  State<labExam> createState() => _labExamState();
}

class _labExamState extends State<labExam> {

  var firstCntrl = TextEditingController();
  var lastCntrl = TextEditingController();
  var fullName = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: firstCntrl,
                        decoration: InputDecoration(
                          label: Text("First Name"),
                          border: OutlineInputBorder()
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: TextField(
                        controller: lastCntrl,
                        decoration: InputDecoration(
                          label: Text("Last Name"),
                          border: OutlineInputBorder()
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    ElevatedButton(onPressed: combineAndShow, child: Text('show'))
                  ],
                ),
              ),
              Text(fullName)
          ],
        ),
      ),
    );
  }

  void combineAndShow() {
    setState(() {
      String name = firstCntrl.text.trim();
    String last = lastCntrl.text.trim();

    name = '${name[0].toUpperCase()}${name.substring(1).toLowerCase()}';
    last = '${last[0].toUpperCase()}${last.substring(1).toLowerCase()}';
    fullName = "$name $last";
    });
    
  }
}